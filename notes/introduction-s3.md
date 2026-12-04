# **Amazon S3 — AWS Solutions Architect Associate**

Amazon **S3 (Simple Storage Service)** is a fully managed, scalable object storage service designed to store and retrieve data over the internet or private AWS network connections.

For the AWS Solutions Architect Associate (SAA-C03) certification, you need to understand not only how S3 works, but also when to use each storage class, how to secure data, reduce costs and design resilient architectures.

## **1. Storage types**

Before studying S3, understand the three fundamental storage models.

**Block storage**

Amazon EBS

Virtual disks divided into blocks.

**File storage**

Amazon EFS

Shared hierarchical file systems.

**Object storage**

Amazon S3

Independent objects accessed through APIs.

| Characteristic | S3                         | EBS             | EFS                  |
| -------------- | -------------------------- | --------------- | -------------------- |
| Storage type   | Object                     | Block           | File                 |
| Access         | HTTP/REST API              | Attached volume | NFS                  |
| Typical use    | Documents, backups, images | OS, databases   | Shared files         |
| Capacity       | Automatically scales       | Provisioned     | Automatically scales |

S3 is not a traditional filesystem or a disk attached to an EC2 instance.

## **2. S3 fundamentals**

S3 organizes data into **buckets** and **objects**.

A general-purpose S3 bucket containing three objects.

### **Bucket**

A container used to store objects.

- Created within a specific AWS Region.
- Standard general-purpose bucket names must be unique across their AWS partition.
- Supports an unlimited number of objects.
- Private by default.

### **Object**

An individual piece of stored data containing:

| Property   | Description                                       |
| ---------- | ------------------------------------------------- |
| Key        | Unique object name within the bucket              |
| Value      | Actual binary content                             |
| Metadata   | Information about the object                      |
| Version ID | Identifies a specific version                     |
| Tags       | Key-value pairs for classification and management |

Example:

```
s3://my-application-files/documents/report.pdf
```

- Bucket: `my-application-files`
- Key: `documents/report.pdf`
- Prefix: `documents/`

General-purpose S3 buckets have a flat structure. Folders are simulated using prefixes.

### **Important limits**

| Property                     | Limit       |
| ---------------------------- | ----------- |
| Total storage                | Unlimited   |
| Number of objects            | Unlimited   |
| Maximum object size          | 50 TB       |
| Single PUT upload            | 5 GB        |
| Recommended multipart upload | From 100 MB |

**Exam attention:** older study materials mention a maximum object size of 5 TB. Current AWS documentation specifies 50 TB.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://docs.aws.amazon.com&sz=32)

Amazon Simple Storage Service+2

## **3. Durability vs. availability**

These are two different concepts frequently tested in the exam.

S3 Standard durability

# **99.999999999%**

11 nines

Probability that your data remains intact.

S3 Standard availability

# **99.99%**

4 nines

Designed availability of your data for access.

S3 Standard automatically stores data across at least three Availability Zones within the same Region.

Multi-AZ redundancy managed automatically by S3.

Durability protects against data loss. Availability determines whether you can access that data at a given moment.

## **4. S3 storage classes**

This is one of the most important S3 topics for the certification.

| Storage class              | Retrieval time  | Min. billed duration | AZs |
| -------------------------- | --------------- | -------------------- | --- |
| Standard                   | Milliseconds    | None                 | 3+  |
| Intelligent-Tiering        | Depends on tier | None                 | 3+  |
| Standard-IA                | Milliseconds    | 30 days              | 3+  |
| One Zone-IA                | Milliseconds    | 30 days              | 1   |
| Glacier Instant Retrieval  | Milliseconds    | 90 days              | 3+  |
| Glacier Flexible Retrieval | 1 min–12 hours  | 90 days              | 3+  |
| Glacier Deep Archive       | 12–48 hours     | 180 days             | 3+  |
| Express One Zone           | Single-digit ms | None                 | 1   |

[image](https://www.google.com/s2/favicons?domain=https://docs.aws.amazon.com&sz=32)

Amazon Simple Storage Service+1

### **When to use each class**

**S3 Standard**

Frequently accessed data.

Example: Website assets, application documents, active data lakes.

**S3 Intelligent-Tiering**

Unknown or unpredictable access patterns.

Example: User-uploaded documents with variable access frequency.

**S3 Standard-IA**

Infrequent access requiring immediate retrieval.

Example: Disaster recovery backups.

**S3 One Zone-IA**

Infrequent access to reproducible data.

Example: Secondary backups, regenerated files.

**Glacier Instant Retrieval**

Rarely accessed data requiring immediate retrieval.

Example: Archived medical records.

**Glacier Flexible Retrieval**

Archives that tolerate retrieval delays.

Example: Long-term backups.

**Glacier Deep Archive**

Long-term retention at the lowest storage cost.

Example: Regulatory records retained for seven years.

**S3 Express One Zone**

Latency-sensitive workloads within one AZ.

Example: High-performance data processing.

### **S3 Intelligent-Tiering**

Automatically moves objects between access tiers based on usage.

Automatic access tiers. Additional asynchronous archive tiers can be enabled.

There are no retrieval fees within Intelligent-Tiering, but monitoring and automation fees apply to eligible objects.

**Exam keyword:** unpredictable access patterns → Intelligent-Tiering.

## **5. S3 Versioning**

Versioning preserves multiple versions of the same object, protecting against accidental deletion and overwriting.

When versioning is enabled:

- Overwriting creates a new version.
- Deleting without a version ID creates a delete marker.
- Removing the delete marker restores access to the previous version.
- Each retained version consumes storage and generates costs.
- Versioning can be suspended, but the bucket cannot return to its original unversioned state.

## **6. S3 Lifecycle Rules**

Lifecycle rules automate transitions between storage classes and object expiration.

Consider an application that generates daily logs.

Example lifecycle policy

1. **Day 0 — S3 Standard**

   Logs are frequently accessed.

2. **Day 30 — Standard-IA**

   Logs become less frequently accessed.

3. **Day 90 — Glacier Flexible Retrieval**

   Logs are retained for auditing.

4. **Day 180 — Glacier Deep Archive**

   Long-term retention.

5. **Day 365 — Expiration**

   Logs are automatically deleted in an unversioned bucket.

Lifecycle rules support transitions, expiration, removal of noncurrent versions and cleanup of incomplete multipart uploads.

**Exam keyword:** automatically reduce storage costs as data ages → Lifecycle Rules.

## **7. S3 Replication**

Replication asynchronously copies objects between buckets.

| Replication | Use case                                                  |
| ----------- | --------------------------------------------------------- |
| SRR         | Log aggregation, separation of environments               |
| CRR         | Disaster recovery, geographic compliance, regional access |

Requirements:

- Versioning enabled on both buckets.
- Appropriate IAM permissions.
- Existing objects require S3 Batch Replication to be replicated.
- Live replication is asynchronous.&#x20;

  [image](https://www.google.com/s2/favicons?domain=https://docs.aws.amazon.com&sz=32)

  Amazon Simple Storage Service+1

## **8. S3 Security**

### **Access control**

| Mechanism           | Purpose                                  |
| ------------------- | ---------------------------------------- |
| IAM Policy          | Grants permissions to IAM identities     |
| Bucket Policy       | Resource-based permissions               |
| ACL                 | Legacy access control mechanism          |
| Block Public Access | Prevents unintended public access        |
| Presigned URL       | Temporary authorized access to an object |

Prefer IAM policies, bucket policies and disabled ACLs for modern architectures.

### **Encryption**

| Encryption  | Key management                    |
| ----------- | --------------------------------- |
| SSE-S3      | S3-managed encryption keys        |
| SSE-KMS     | AWS KMS keys                      |
| DSSE-KMS    | Dual-layer server-side encryption |
| SSE-C       | Customer-provided encryption keys |
| Client-side | Encryption before uploading       |

SSE-S3 is the default encryption for new objects unless another supported encryption configuration is selected.

For encryption in transit, use HTTPS/TLS.

### **Presigned URLs**

Allow clients to upload or download private objects temporarily without receiving AWS credentials.

This architecture avoids transferring large files through your backend, reducing application server load.

## **9. S3 Object Lock**

Prevents object versions from being overwritten or permanently deleted for a retention period using the **WORM** (Write Once, Read Many) model.

| Mode       | Behavior                                                                            |
| ---------- | ----------------------------------------------------------------------------------- |
| Governance | Authorized users can bypass retention                                               |
| Compliance | Nobody, including the root user, can shorten retention or delete protected versions |
| Legal Hold | Indefinite protection until explicitly removed                                      |

**Exam keyword:** immutable regulatory records → Object Lock in Compliance mode.

## **10. S3 performance**

| Feature               | Purpose                                                       |
| --------------------- | ------------------------------------------------------------- |
| Multipart Upload      | Parallel uploads of large objects                             |
| Byte-Range Fetch      | Download specific portions of an object                       |
| Transfer Acceleration | Accelerate long-distance transfers through AWS edge locations |
| CloudFront            | Cache content closer to users                                 |
| Gateway VPC Endpoint  | Private S3 access from a VPC without a NAT Gateway            |

S3 also provides strong read-after-write consistency for object writes, overwrites, deletes and listing operations.

## **11. S3 Event Notifications**

S3 can trigger asynchronous processing when objects are created or deleted.

Example: a user uploads an image to S3, which triggers a Lambda function to generate a thumbnail.

Event notifications provide at-least-once delivery. Consumers should be idempotent.

## **12. S3 pricing**

S3 costs depend primarily on:

- Stored data volume.
- Storage class.
- API requests.
- Data retrieval.
- Data transfer.
- Replication.
- Monitoring and management features.

Moving everything to Glacier does not necessarily reduce total costs. Retrieval fees, minimum storage durations and access frequency must be considered.

## **13. Certification cheat sheet**

| Exam scenario                             | Solution                       |
| ----------------------------------------- | ------------------------------ |
| Unpredictable access patterns             | Intelligent-Tiering            |
| Frequently accessed files                 | Standard                       |
| Rare access with immediate retrieval      | Standard-IA or Glacier Instant |
| Reproducible, infrequently accessed files | One Zone-IA                    |
| Seven-year archival retention             | Glacier Deep Archive           |
| Accidental deletion protection            | Versioning                     |
| Regulatory immutability                   | Object Lock                    |
| Regional disaster recovery                | CRR                            |
| Automatic storage optimization by age     | Lifecycle Rules                |
| Temporary private file access             | Presigned URL                  |
| Private access from EC2                   | Gateway VPC Endpoint           |
| Large file upload                         | Multipart Upload               |
| Global content distribution               | CloudFront + S3                |
| Asynchronous file processing              | S3 Events + Lambda/SQS         |

## **14. Practice with AWS CLI**

You can practice these fundamentals using your local AWS emulator by adding its endpoint URL to the following commands.

```
# Create a bucket
aws s3 mb s3://my-study-bucket

# Upload a file
aws s3 cp report.pdf s3://my-study-bucket/

# List objects
aws s3 ls s3://my-study-bucket/

# Download an object
aws s3 cp s3://my-study-bucket/report.pdf .

# Enable versioning
aws s3api put-bucket-versioning \
  --bucket my-study-bucket \
  --versioning-configuration Status=Enabled

# Generate a presigned URL for 5 minutes
aws s3 presign s3://my-study-bucket/report.pdf \
  --expires-in 300
```

Emulator support for advanced S3 features may differ from AWS itself.

## **Official study resources**

- [Amazon S3 User Guide](https://docs.aws.amazon.com/AmazonS3/latest/userguide/Welcome.html?utm_source=chatgpt.com)
- [S3 Storage Classes](https://aws.amazon.com/s3/storage-classes/?utm_source=chatgpt.com)
- [S3 Pricing](https://aws.amazon.com/s3/pricing/?utm_source=chatgpt.com)
- [S3 Security Best Practices](https://docs.aws.amazon.com/AmazonS3/latest/userguide/security-best-practices.html?utm_source=chatgpt.com)
- [AWS Solutions Architect Associate Certification](https://aws.amazon.com/certification/certified-solutions-architect-associate/?utm_source=chatgpt.com)

Prioritize **storage classes, lifecycle rules, security, versioning and replication** before moving on to EBS and EFS.
