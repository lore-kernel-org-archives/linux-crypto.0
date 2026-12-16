Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454957;
	b=2RK3S6uNxtYriWMoEwq+9mADJTaHnqkSOdpArqZe8EDAee8lvdGBPpsoPjRkwAQ70EkQ
	 fIc1hFvm6AkRDgUPqFsIN2TUYY4dc+94Ge/4vayF3lQTVz0RjNQc7OtD1fdi5TOMlDyL6
	 faNQJYV6G8kByY5whO1I3qAaZ+e5kjVLXCXK0GCP72q337XshNNfrfKQzfT1IZNg+Nwls
	 7eeMf9BKmx46LQN9a7G9gN4SrVdIv0StQNB+qO2EJEdi6w5L/qXb/HP0OJXvHM5ULTy/S
	 B4zAr223o79lZiV5FSBU4mn+zSW8Edc43hIHIgy70kPX26wi51jUJt7GrsB7xwbElYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454957;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0fjOB0o9ItYQNSNEvtrvqSIK0V1kBStO5vYHQOr/EsU=;
	b=uWA9F++WEhP2p1WEtVEF/3supOskSSANHWHbsqdPsZin/4bJ9T0KlMTrSiAQILpU+Emk
	 CBfMy9v2K2RjiuODTMoq+7YciJSuyucz60iNOcLZRkh40n0AJDPjJdN194d7IAGxUDfXI
	 S6Sd+jBa+sQDBFgF4oDpngkrubyCWYkwql/bv7r03agpmRhBVAD8uDw5juw09/zVowdUq
	 kIVKirrQ1MXNYHQeF4Ck03rUvRQM+kqcTNjshxkFj924SQU1tQJM6WJz4Swc1wQMC/wHJ
	 uMXV9POotOCJxskm82PZCJ81yQ10K4ujp4MJX+N6Lymb71R4JS02bvJqVLpq3UPl0pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nskhXdq3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 04DB760A3834;
	Wed, 16 Dec 2026 21:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nskhXdq3
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 371BC1F01562;
	Wed, 16 Dec 2026 21:02:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454956;
	bh=0fjOB0o9ItYQNSNEvtrvqSIK0V1kBStO5vYHQOr/EsU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nskhXdq3rq80oxzRVgL6ispBSBKFkYIXwq2l/IRrpnim37fsM+J7CF4Umd7mo75nI
	 lTlTzrs/9E0tNS0nlNi81wy9G7XbMXIeHHkGRNXeex+6XgoeAs8bYBXerQk7DLOOLo
	 Y3BLKXTclJ6MrZLBU4q9b/7Pg573Ssjo954jXO13t0D6CK8v86jTq9qs83D4mC2dhk
	 SiFzl6A2DPq+3Hwep1KGGKtlzn0M31u7wLLEwtU5nRgXQdWj2/iXaGrFPKUzSI20cG
	 4DEP4oqtzYpFV6NdOrj0ZU8L73HfUAGtbCEGBhUTwY4mY8EYxt1IXcjaCd/ktex0jF
	 1yNBKobYZrXOA==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>,
	David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	sigma star Kernel Team <upstream+dcp@sigma-star.at>,
	Sumit Garg <sumit.garg@kernel.org>,
	Jonathan McDowell <noodles@meta.com>
Subject: [PATCH v3 20/37] tpm: Use a static parameter body in tpm2_create_primary()
Date: Wed, 16 Dec 2026 23:00:54 +0200
Message-ID: <20261216210111.2704474-21-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216210111.2704474-1-jarkko@kernel.org>
References: <20261216210111.2704474-1-jarkko@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Only the hierarchy handle and authorization vary in tpm2_create_primary().
Encode the sensitive area, ECC template, outside information and PCR
selection in one packed big-endian structure. Derive the two TPM2B lengths
from their contents and check the 40-byte size at build time.

Append the body in one call instead of allocating an 8 KiB scratch buffer.
Drop the now unused sized buffer helpers and TPM2B length update in
tpm_buf_append(). Keep tpm_buf_append_handle() private to the driver.

Cc: linux-integrity@vger.kernel.org
Cc: Eric Biggers <ebiggers@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jonathan McDowell <noodles@meta.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm-buf.c       |  55 +------------
 drivers/char/tpm/tpm.h           |  10 ++-
 drivers/char/tpm/tpm2-sessions.c | 134 +++++++++++++++----------------
 include/linux/tpm_buf.h          |  13 +--
 4 files changed, 76 insertions(+), 136 deletions(-)

diff --git a/drivers/char/tpm/tpm-buf.c b/drivers/char/tpm/tpm-buf.c
index 76d62a5d13ce..86080f2adc0c 100644
--- a/drivers/char/tpm/tpm-buf.c
+++ b/drivers/char/tpm/tpm-buf.c
@@ -46,21 +46,6 @@ static void __tpm_buf_reset(struct tpm_buf *buf, u16 buf_size, u16 tag,
 	head->ordinal = cpu_to_be32(ordinal);
 }
 
-static void __tpm_buf_reset_sized(struct tpm_buf *buf, u16 buf_size)
-{
-	__tpm_buf_size_invariant(buf, buf_size);
-
-	if (buf->flags & TPM_BUF_INVALID)
-		return;
-
-	buf->flags = TPM_BUF_TPM2B;
-	buf->length = 2;
-	buf->capacity = buf_size - sizeof(*buf);
-	buf->handles = 0;
-	buf->data[0] = 0;
-	buf->data[1] = 0;
-}
-
 /**
  * tpm_buf_init() - Initialize a TPM command
  * @buf:	A &tpm_buf
@@ -75,17 +60,6 @@ void tpm_buf_init(struct tpm_buf *buf, u16 buf_size, u16 tag, u32 ordinal)
 }
 EXPORT_SYMBOL_GPL(tpm_buf_init);
 
-/**
- * tpm_buf_init_sized() - Initialize a sized buffer
- * @buf:	A &tpm_buf
- * @buf_size:	Size of the buffer.
- */
-void tpm_buf_init_sized(struct tpm_buf *buf, u16 buf_size)
-{
-	memset(buf, 0, buf_size);
-	__tpm_buf_reset_sized(buf, buf_size);
-}
-
 /**
  * tpm_buf_reset() - Re-initialize a TPM command
  * @buf:	A &tpm_buf
@@ -133,11 +107,7 @@ void tpm_buf_append(struct tpm_buf *buf, const u8 *new_data, u16 new_length)
 
 	memcpy(&buf->data[buf->length], new_data, new_length);
 	buf->length += new_length;
-
-	if (buf->flags & TPM_BUF_TPM2B)
-		((__be16 *)buf->data)[0] = cpu_to_be16(buf->length - 2);
-	else
-		((struct tpm_header *)buf->data)->length = cpu_to_be32(buf->length);
+	((struct tpm_header *)buf->data)->length = cpu_to_be32(buf->length);
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append);
 
@@ -163,29 +133,6 @@ void tpm_buf_append_u32(struct tpm_buf *buf, const u32 value)
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_u32);
 
-/**
- * tpm_buf_append_handle() - Add a handle
- * @buf:	&tpm_buf instance
- * @handle:	a TPM object handle
- *
- * Add a handle to the buffer, and increase the count tracking the number of
- * handles in the command buffer. Works only for command buffers.
- */
-void tpm_buf_append_handle(struct tpm_buf *buf, u32 handle)
-{
-	if (buf->flags & TPM_BUF_INVALID)
-		return;
-
-	if (buf->flags & TPM_BUF_TPM2B) {
-		WARN(1, "tpm-buf: invalid type: TPM2B\n");
-		buf->flags |= TPM_BUF_INVALID;
-		return;
-	}
-
-	tpm_buf_append_u32(buf, handle);
-	buf->handles++;
-}
-
 /**
  * tpm_buf_read_u16() - Read 16-bit word from a TPM buffer
  * @buf:	&tpm_buf instance
diff --git a/drivers/char/tpm/tpm.h b/drivers/char/tpm/tpm.h
index 4342db038960..9ae30d4cfdab 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -59,10 +59,18 @@ extern const struct file_operations tpmrm_fops;
 extern struct idr dev_nums_idr;
 
 ssize_t tpm_transmit(struct tpm_chip *chip, u8 *buf, size_t bufsiz);
-void tpm_buf_init_sized(struct tpm_buf *buf, u16 buf_size);
 int tpm_get_timeouts(struct tpm_chip *);
 int tpm_auto_startup(struct tpm_chip *chip);
 
+static inline void tpm_buf_append_handle(struct tpm_buf *buf, u32 handle)
+{
+	if (buf->flags & TPM_BUF_INVALID)
+		return;
+
+	tpm_buf_append_u32(buf, handle);
+	buf->handles++;
+}
+
 static inline void tpm_buf_append_empty_auth(struct tpm_buf *buf, u32 handle)
 {
 	tpm_buf_append_u32(buf, 9);		/* total length of auth */
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index d786f2358a6e..dfb1590ef0f2 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -1236,85 +1236,77 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
 			       u32 *handle, u8 *name)
 {
-	struct tpm_buf *template __free(kfree) = NULL;
+	/*
+	 * User space must be able to recreate and certify the NULL primary.
+	 * Follow TCG TPM v2.0 Provisioning Guidance for the SRK ECC key H
+	 * template (H has zero size unique points).
+	 */
+	static const struct {
+		struct {
+			__be16 size;
+			struct {
+				__be16 user_auth_size;
+				__be16 data_size;
+			} __packed sensitive;
+		} __packed in_sensitive;
+		struct {
+			__be16 size;
+			struct {
+				__be16 object_type;
+				__be16 name_alg;
+				__be32 object_attributes;
+				__be16 auth_policy_size;
+				struct {
+					struct {
+						__be16 algorithm;
+						__be16 key_bits;
+						__be16 mode;
+					} __packed symmetric;
+					__be16 scheme;
+					__be16 curve_id;
+					__be16 kdf;
+				} __packed parameters;
+				struct {
+					__be16 x_size;
+					__be16 y_size;
+				} __packed unique;
+			} __packed public_area;
+		} __packed in_public;
+		struct {
+			__be16 size;
+		} __packed outside_info;
+		struct {
+			__be32 count;
+		} __packed creation_pcr;
+	} __packed body = {
+		.in_sensitive.size = cpu_to_be16(sizeof(body.in_sensitive.sensitive)),
+		.in_public.size = cpu_to_be16(sizeof(body.in_public.public_area)),
+		.in_public.public_area = {
+			.object_type = cpu_to_be16(TCG_ALG_ECC),
+			.name_alg = cpu_to_be16(TCG_ALG_SHA256),
+			.object_attributes = cpu_to_be32(TPM2_OA_NULL_KEY),
+			.parameters = {
+				.symmetric = {
+					.algorithm = cpu_to_be16(TCG_ALG_AES),
+					.key_bits = cpu_to_be16(AES_KEY_BITS),
+					.mode = cpu_to_be16(TCG_ALG_CFB),
+				},
+				.scheme = cpu_to_be16(TCG_ALG_NULL),
+				.curve_id = cpu_to_be16(TPM2_ECC_NIST_P256),
+				.kdf = cpu_to_be16(TCG_ALG_NULL),
+			},
+		},
+	};
+	static_assert(sizeof(body) == 40);
 	struct tpm_buf *buf = tpm_chip_buf(chip);
 	int rc;
 
-	template = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!template)
-		return -ENOMEM;
-
 	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_SESSIONS, TPM2_CC_CREATE_PRIMARY);
-	tpm_buf_init_sized(template, TPM_BUFSIZE);
-
-	/*
-	 * create the template.  Note: in order for userspace to
-	 * verify the security of the system, it will have to create
-	 * and certify this NULL primary, meaning all the template
-	 * parameters will have to be identical, so conform exactly to
-	 * the TCG TPM v2.0 Provisioning Guidance for the SRK ECC
-	 * key H template (H has zero size unique points)
-	 */
-
-	/* key type */
-	tpm_buf_append_u16(template, TCG_ALG_ECC);
-
-	/* name algorithm */
-	tpm_buf_append_u16(template, TCG_ALG_SHA256);
-
-	/* object properties */
-	tpm_buf_append_u32(template, TPM2_OA_NULL_KEY);
-
-	/* sauth policy (empty) */
-	tpm_buf_append_u16(template, 0);
-
-	/* BEGIN parameters: key specific; for ECC*/
-
-	/* symmetric algorithm */
-	tpm_buf_append_u16(template, TCG_ALG_AES);
-
-	/* bits for symmetric algorithm */
-	tpm_buf_append_u16(template, AES_KEY_BITS);
-
-	/* algorithm mode (must be CFB) */
-	tpm_buf_append_u16(template, TCG_ALG_CFB);
-
-	/* scheme (NULL means any scheme) */
-	tpm_buf_append_u16(template, TCG_ALG_NULL);
-
-	/* ECC Curve ID */
-	tpm_buf_append_u16(template, TPM2_ECC_NIST_P256);
-
-	/* KDF Scheme */
-	tpm_buf_append_u16(template, TCG_ALG_NULL);
-
-	/* unique: key specific; for ECC it is two zero size points */
-	tpm_buf_append_u16(template, 0);
-	tpm_buf_append_u16(template, 0);
-
-	/* END parameters */
 
 	/* primary handle */
 	tpm_buf_append_u32(buf, hierarchy);
 	tpm_buf_append_empty_auth(buf, TPM2_RS_PW);
-
-	/* sensitive create size is 4 for two empty buffers */
-	tpm_buf_append_u16(buf, 4);
-
-	/* sensitive create auth data (empty) */
-	tpm_buf_append_u16(buf, 0);
-
-	/* sensitive create sensitive data (empty) */
-	tpm_buf_append_u16(buf, 0);
-
-	/* the public template */
-	tpm_buf_append(buf, template->data, template->length);
-
-	/* outside info (empty) */
-	tpm_buf_append_u16(buf, 0);
-
-	/* creation PCR (none) */
-	tpm_buf_append_u32(buf, 0);
+	tpm_buf_append(buf, (const u8 *)&body, sizeof(body));
 
 	rc = tpm_transmit_cmd(chip, 0, "TPM2_CreatePrimary");
 
diff --git a/include/linux/tpm_buf.h b/include/linux/tpm_buf.h
index b5e5022d24f8..e9763b3bfd21 100644
--- a/include/linux/tpm_buf.h
+++ b/include/linux/tpm_buf.h
@@ -25,17 +25,11 @@
 #include <linux/bits.h>
 
 enum tpm_buf_flags {
-	/* TPM2B format: */
-	TPM_BUF_TPM2B		= BIT(0),
-	/* The buffer is in invalid and unusable state: */
-	TPM_BUF_INVALID		= BIT(1),
-	TPM_BUF_HMAC		= BIT(2),
+	TPM_BUF_INVALID		= BIT(0),
+	TPM_BUF_HMAC		= BIT(1),
 };
 
-/*
- * A buffer for constructing and parsing TPM commands, responses and sized
- * (TPM2B) buffers.
- */
+/* A buffer for constructing TPM commands and parsing responses. */
 struct tpm_buf {
 	u8 flags;
 	u8 handles;
@@ -53,6 +47,5 @@ void tpm_buf_append_u16(struct tpm_buf *buf, const u16 value);
 void tpm_buf_append_u32(struct tpm_buf *buf, const u32 value);
 bool tpm_buf_read_u16(struct tpm_buf *buf, off_t *offset, u16 *value);
 bool tpm_buf_read_u32(struct tpm_buf *buf, off_t *offset, u32 *value);
-void tpm_buf_append_handle(struct tpm_buf *buf, u32 handle);
 
 #endif
-- 
2.47.3

