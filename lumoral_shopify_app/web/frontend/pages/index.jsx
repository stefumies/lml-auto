import { Button, Card, Page, Layout, Text, BlockStack } from '@shopify/polaris';
import { TitleBar } from '@shopify/app-bridge-react';
import { useTranslation } from 'react-i18next';
import React from 'react';

export default function HomePage() {
  const { t } = useTranslation();

  return (
    <Page fullWidth>
      <TitleBar title={t('HomePage.title')} />
      <Layout>
        <Layout.Section>
          <Card sectioned>
            <BlockStack gap="300">
              <Text as="h2" variant="headingMd">
                {t('HomePage.subscriptionAdminHeading')}
              </Text>
              <Text as="p" variant="bodyMd">
                {t('HomePage.subscriptionAdminDescription')}
              </Text>
              <div>
                <Button url="/subscriptions" primary>
                  {t('HomePage.goToSubscriptions')}
                </Button>
              </div>
            </BlockStack>
          </Card>
        </Layout.Section>
      </Layout>
    </Page>
  );
}
