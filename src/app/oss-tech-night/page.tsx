import { EventPage } from '@/components/EventPage'
import { Layout } from '@/components/Layout'
import { OSS_TECH_NIGHT } from '@/config/archive/oss-tech-night'
import { Metadata } from 'next'

export const metadata: Metadata = {
  title: OSS_TECH_NIGHT.name,
  description: OSS_TECH_NIGHT.summary,
}

export default function Page() {
  return (
    <Layout>
      <EventPage event={OSS_TECH_NIGHT} href="/oss-tech-night" />
    </Layout>
  )
}
