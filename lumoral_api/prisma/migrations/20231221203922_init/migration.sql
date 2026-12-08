-- CreateEnum
CREATE TYPE "Locale" AS ENUM ('en');

-- CreateEnum
CREATE TYPE "FeedbackQuestionExpectedType" AS ENUM ('boolean', 'integer');

-- CreateTable
CREATE TABLE "customer" (
    "id" SERIAL NOT NULL,
    "auth_provider_id" TEXT NOT NULL,
    "accepts_marketing" BOOLEAN NOT NULL DEFAULT false,
    "accepts_marketing_at" TIMESTAMP(3),
    "agreeds_terms_and_conditions" BOOLEAN NOT NULL DEFAULT false,
    "agreeds_terms_and_conditions_at" TIMESTAMP(3),
    "device_serial_number" VARCHAR(255),
    "reason_of_purchase" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "time_zone" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "customer_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "schedule_recommendation" (
    "id" SERIAL NOT NULL,
    "cron_expression" VARCHAR(255) NOT NULL,
    "title" VARCHAR(255) NOT NULL,
    "active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "schedule_recommendation_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "schedule_recommendation_translation" (
    "id" SERIAL NOT NULL,
    "schedule_recommendation_id" INTEGER NOT NULL,
    "locale" "Locale" NOT NULL,
    "title" VARCHAR(255) NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "schedule_recommendation_translation_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "schedule" (
    "id" SERIAL NOT NULL,
    "customer_id" INTEGER NOT NULL,
    "day_of_week" INTEGER NOT NULL,
    "treatment_time" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "schedule_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "reschedule" (
    "id" SERIAL NOT NULL,
    "customer_id" INTEGER NOT NULL,
    "date" TIMESTAMP(3) NOT NULL,
    "replaced_date" TIMESTAMP(3) NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "reschedule_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "treatment" (
    "id" SERIAL NOT NULL,
    "customer_id" INTEGER NOT NULL,
    "date" TIMESTAMP(3) NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "treatment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "session" (
    "id" SERIAL NOT NULL,
    "treatment_id" INTEGER NOT NULL,
    "started_at" TIMESTAMP(3) NOT NULL,
    "finished_at" TIMESTAMP(3) NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "session_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feedback_question" (
    "id" SERIAL NOT NULL,
    "question" VARCHAR(255) NOT NULL,
    "question_order" INTEGER NOT NULL,
    "tag" VARCHAR(255) NOT NULL,
    "tag_color" VARCHAR(7) NOT NULL,
    "expected_type" "FeedbackQuestionExpectedType" NOT NULL,
    "active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "feedback_question_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feedback_question_translation" (
    "id" SERIAL NOT NULL,
    "locale" "Locale" NOT NULL,
    "feedback_question_id" INTEGER NOT NULL,
    "question" VARCHAR(255) NOT NULL,
    "tag" VARCHAR(255) NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "feedback_question_translation_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feedback" (
    "id" SERIAL NOT NULL,
    "treatment_id" INTEGER NOT NULL,
    "feedback_question_id" INTEGER NOT NULL,
    "response" JSONB NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "feedback_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "customer_auth_provider_id_idx" ON "customer"("auth_provider_id");

-- CreateIndex
CREATE UNIQUE INDEX "customer_auth_provider_id_key" ON "customer"("auth_provider_id");

-- CreateIndex
CREATE INDEX "schedule_recommendation_translation_locale_schedule_recomme_idx" ON "schedule_recommendation_translation"("locale", "schedule_recommendation_id");

-- CreateIndex
CREATE UNIQUE INDEX "schedule_recommendation_translation_locale_schedule_recomme_key" ON "schedule_recommendation_translation"("locale", "schedule_recommendation_id");

-- CreateIndex
CREATE INDEX "schedule_customer_id_day_of_week_idx" ON "schedule"("customer_id", "day_of_week");

-- CreateIndex
CREATE UNIQUE INDEX "schedule_customer_id_day_of_week_key" ON "schedule"("customer_id", "day_of_week");

-- CreateIndex
CREATE INDEX "reschedule_customer_id_date_idx" ON "reschedule"("customer_id", "date");

-- CreateIndex
CREATE INDEX "treatment_customer_id_date_idx" ON "treatment"("customer_id", "date");

-- CreateIndex
CREATE UNIQUE INDEX "treatment_customer_id_date_key" ON "treatment"("customer_id", "date");

-- CreateIndex
CREATE INDEX "session_treatment_id_started_at_idx" ON "session"("treatment_id", "started_at");

-- CreateIndex
CREATE INDEX "feedback_question_question_order_idx" ON "feedback_question"("question_order");

-- CreateIndex
CREATE INDEX "feedback_question_translation_locale_feedback_question_id_idx" ON "feedback_question_translation"("locale", "feedback_question_id");

-- CreateIndex
CREATE UNIQUE INDEX "feedback_question_translation_locale_feedback_question_id_key" ON "feedback_question_translation"("locale", "feedback_question_id");

-- CreateIndex
CREATE INDEX "feedback_treatment_id_feedback_question_id_idx" ON "feedback"("treatment_id", "feedback_question_id");

-- CreateIndex
CREATE UNIQUE INDEX "feedback_treatment_id_feedback_question_id_key" ON "feedback"("treatment_id", "feedback_question_id");

-- AddForeignKey
ALTER TABLE "schedule_recommendation_translation" ADD CONSTRAINT "schedule_recommendation_translation_schedule_recommendatio_fkey" FOREIGN KEY ("schedule_recommendation_id") REFERENCES "schedule_recommendation"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "schedule" ADD CONSTRAINT "schedule_customer_id_fkey" FOREIGN KEY ("customer_id") REFERENCES "customer"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "reschedule" ADD CONSTRAINT "reschedule_customer_id_fkey" FOREIGN KEY ("customer_id") REFERENCES "customer"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "treatment" ADD CONSTRAINT "treatment_customer_id_fkey" FOREIGN KEY ("customer_id") REFERENCES "customer"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "session" ADD CONSTRAINT "session_treatment_id_fkey" FOREIGN KEY ("treatment_id") REFERENCES "treatment"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feedback_question_translation" ADD CONSTRAINT "feedback_question_translation_feedback_question_id_fkey" FOREIGN KEY ("feedback_question_id") REFERENCES "feedback_question"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feedback" ADD CONSTRAINT "feedback_treatment_id_fkey" FOREIGN KEY ("treatment_id") REFERENCES "treatment"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feedback" ADD CONSTRAINT "feedback_feedback_question_id_fkey" FOREIGN KEY ("feedback_question_id") REFERENCES "feedback_question"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
