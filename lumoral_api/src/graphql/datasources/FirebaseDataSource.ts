import { type UserRecord } from 'firebase-admin/auth';
import firebaseApp from '../../firebase/admin.js';
import logger from '../../logger.js';
import DataLoader from 'dataloader';
import { type InputMaybe } from '../generated/graphql.js';

export type CreateFirebaseUserInput = {
  email: string;
  fullName: string;
  password: string;
};

export type UpdateFirebaseUserInput = {
  id: string;
  email?: InputMaybe<string>;
  fullName?: InputMaybe<string>;
};

export default class FirebaseDataSource {
  private readonly batchUsers = new DataLoader<string, UserRecord>(async (ids) => {
    const { users } = await firebaseApp.auth().getUsers([...ids].map((id) => ({ uid: id })));
    const userIdToUserMap = Object.fromEntries(users.map((user) => [user.uid, user]));
    return ids.map((id) => userIdToUserMap[id]);
  });

  constructor() {}

  async createUser(input: CreateFirebaseUserInput) {
    return await firebaseApp.auth().createUser({
      email: input.email,
      password: input.password,
      displayName: input.fullName,
      disabled: false,
    });
  }

  async updateUser(input: UpdateFirebaseUserInput) {
    const { id, fullName, email } = input;
    return await firebaseApp.auth().updateUser(id, {
      ...(fullName && { displayName: fullName }),
      ...(email && { email }),
    });
  }

  async deleteUser(id: string) {
    return await firebaseApp.auth().deleteUser(id);
  }

  async getUserById(id: string) {
    return this.batchUsers.load(id);
  }

  async getUserByEmail(email: string) {
    try {
      return await firebaseApp.auth().getUserByEmail(email);
    } catch (error) {
      logger.error(error);
      return null;
    }
  }

  async getDecodedIdToken(bearerToken: string) {
    try {
      return await firebaseApp.auth().verifyIdToken(bearerToken.split(' ')[1]);
    } catch (error) {
      logger.error(error);
      return null;
    }
  }
}
