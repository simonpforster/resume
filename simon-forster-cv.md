# **Simon Forster** \hfill Backend Software Engineer · London, UK  

simon.forster98@gmail.com · +44 7501 397500 · github.com/simonpforster · linkedin.com/in/simonpforster

## Summary

Backend Software Engineer with 5+ years building high-throughput event-driven Scala microservices. Experienced in designing new services and modernising legacy systems to make platforms simpler and more reliable while operating at a global scale.

## Experience

### Backend Software Developer — Sky, London \hfill October 2022 – Present

Maintained and modernised legacy microservices for the global commerce backend behind NOW (UK) and Peacock (US), across user management, partnerships and CRM.

- Modernised 6 legacy services to department standards and decommissioned 4 more, simplifying the platform
- Led the planning to onboard a Kafka-to-HTTP service onto continuous deployment (CD), designing custom performance tests where the department's standard testing framework didn't fit

**Centralised OTP Service** (2025) · Scala, Cats Effect, Kafka, MongoDB, DynamoDB

Multiple teams across the department had built their own one-time-password (OTP) implementations, duplicating effort and logic.

- Led the design and architecture of a centralised OTP service to replace them
- Delivered on a tight deadline as a hard dependency for another major project's go-live
- Load-tested to 2,000 requests/sec at p99 under 100ms, with rate limiting and autoscaling for higher peaks
- Enabled new teams to onboard within a week, with configurable code expiry and maximum attempts
- Migrated the database from MongoDB to DynamoDB, reducing costs and improving latency by 50%

**B2B Gift Card Orchestrator** (2024) · Scala, Akka, Kafka, Cassandra, SFTP

Sky's gift card product, generating €1M annually in Germany, needed to launch in the US, but the legacy services were unreliable and couldn't support multiple regional partners.

- Co-designed a reliable replacement service, and independently designed its auditing mechanism
- Generated batches of up to 1M gift cards, delivered to distributors via SFTP for sale through retail vendors
- Tracked each card's status in real time as vendors activated and deactivated it through purchases and returns
- Launched the service in the US in late 2024, and replaced the legacy European service in mid 2025

### Scala Developer — QA Consulting, Remote \hfill May 2021 – August 2022

Developed Scala services for HMRC's Digital Transformation programme on the Multi-channel Digital Tax Platform.

- Helped deliver a service connecting UK border authorities with brand owners, letting rights holders decide whether counterfeit or illegal goods seized at the border should be destroyed
- Contributed to services supporting HMRC's implementation of the UK Digital Services Tax (DST)

## Skills

**Programming languages & frameworks:** Scala, Cats, Cats Effect, Akka, Rust

**Data & messaging:** Kafka, MongoDB, Cassandra, DynamoDB, Amazon Keyspaces

**Infrastructure & practices:** AWS, Kubernetes, Docker, GitHub Actions, CI/CD, microservices, event-driven architecture, performance and load testing

**Languages:** English (native), French (native)

## Education

**BSc Mathematical Sciences** — University of Bath \hfill 2017 – 2020
