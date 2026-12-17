Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551553;
	b=RDV4HGMIpUoOdyJjti61DjVlNH+Gz7R3fFm7IkCUQGEg6ytoIE4r31m7XNO6lYXJxAhu
	 rOQ6FTEfVFzA744rpb53zpyXoJTVquE21BWku1+GDz+BqF9jbK4aa40oD3y28tWgMRX1e
	 bohxWlcJMB8UFMajPEXq0JKd8xRNYNOs9EVXDJ8wxxM1zKjNp6nIaYwVSjVKAYXbguC2B
	 tPXjUAuHg2UhEGWiwyUYorj2iXb0jFbn53SLoaDgWTwslUSDPjGc9aiRsWCJjA0ay2dzn
	 uk105Wo0NdEqFDSq2FNnu9sVByBtyJ1QrPTt5a0Yo5y9decJtE+5w3FY+yEx0D+9tsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551553;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Fn5u8T+GzqtOlFBAvWG+q0IJhVc7JRfaF2DvelShIo0=;
	b=oicQV4/3XScvNXCFzt3kM/haxDx2V2CxPmiclUIa2Lg1ZPqFepn2MyixT7y7e/i30OrF
	 KUGLZT2++W3X/FbsXd9t1Q58a17VnaltyK3GKZ8H208b51/nauZqPjAgsiVevG0CX/7HI
	 g2I86QmxI/a/YfWw2Nc+XqCKE/nzCjv8rF3vDuROAsvzXBna281TbWmXdh8vIawTE81T9
	 KqdvcFklOJodivyc4JD2pl5st4/PG0MueVb7ADAw09poDDY6qz3H7vm8L4I24S0oe50Ld
	 6JXU4rgnrzrqAQgmk1B+734geFdnic+cD9EjwC7bWctk/axJBqGJdptgRUw3E+IR+Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DAoWgupN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 75566606A332;
	Thu, 17 Dec 2026 23:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DAoWgupN
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3EF931F00AC4;
	Thu, 17 Dec 2026 23:52:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551553;
	bh=Fn5u8T+GzqtOlFBAvWG+q0IJhVc7JRfaF2DvelShIo0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DAoWgupNud8FJRON7XpiiDvT92/3QRU6KH/8BuZ6g0LMGAtVfEtBcMZhinxGmsnTj
	 NUzk2fyfAJwgwVSuYNpv99qlPds49599mbf9TiKmZe4P3UcR0jnnSuAJtTUzmu8ekg
	 zE8oXRrdmrwyZI05lILkdWx7BwR44SvM63Tdxe9RPEdQuzgluPj2HCeyvZaim9k68t
	 VXWBgQWDEGwB/HlQaDBJYnABbWor8FRHsE57TWZfmxg0Ia2oPDAx4szCKnAcYp+tPq
	 FDDd/1sPXkZVlYXljxLfpeFfo6dXBOVPotVYlGNG7XenKWLVfVYzIm7M65qPoyA9vW
	 /t0y7i0r1G65g==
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
	Hannes Reinecke <hare@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>,
	Matthew Garrett <matthewg@nvidia.com>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	Jonathan McDowell <noodles@meta.com>
Subject: [PATCH v5 20/38] tpm: Use a static parameter body in tpm2_create_primary()
Date: Fri, 18 Dec 2026 01:50:48 +0200
Message-ID: <20261217235106.2732079-21-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217235106.2732079-1-jarkko@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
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

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

TPM2_CreatePrimary allocates an 8 KiB scratch buffer for 40 bytes of
constant parameters. Append a packed big-endian structure instead.
Derive both TPM2B lengths from their contents and check the total size
at build time.

The chip buffer is now the only command buffer. Embed struct tpm_buf
directly in the chip and use sizeof(buf->data) for its capacity. Drop
the sized-buffer helpers and the size argument to tpm_buf_init().

Cc: linux-integrity@vger.kernel.org
Cc: Eric Biggers <ebiggers@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jonathan McDowell <noodles@meta.com>
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm-buf.c                | 135 +++-------------------
 drivers/char/tpm/tpm-chip.c               |   2 +-
 drivers/char/tpm/tpm-interface.c          |   2 +-
 drivers/char/tpm/tpm-sysfs.c              |   2 +-
 drivers/char/tpm/tpm.h                    |  10 +-
 drivers/char/tpm/tpm1-cmd.c               |  14 +--
 drivers/char/tpm/tpm2-cmd.c               |  29 +++--
 drivers/char/tpm/tpm2-sessions.c          | 134 ++++++++++-----------
 drivers/char/tpm/tpm2-space.c             |   4 +-
 drivers/char/tpm/tpm_vtpm_proxy.c         |   4 +-
 include/linux/tpm.h                       |   4 +-
 include/linux/tpm_buf.h                   |  28 +++--
 security/keys/trusted-keys/trusted_tpm1.c |   8 +-
 security/keys/trusted-keys/trusted_tpm2.c |   6 +-
 14 files changed, 139 insertions(+), 243 deletions(-)

diff --git a/drivers/char/tpm/tpm-buf.c b/drivers/char/tpm/tpm-buf.c
index 457595911657..0348bfaeb089 100644
--- a/drivers/char/tpm/tpm-buf.c
+++ b/drivers/char/tpm/tpm-buf.c
@@ -5,127 +5,57 @@
 
 #include "tpm.h"
 
-static void __tpm_buf_size_invariant(struct tpm_buf *buf, u16 buf_size)
-{
-	u32 buf_size_2 = (u32)buf->capacity + (u32)sizeof(*buf);
-
-	if (!buf->capacity) {
-		if (buf_size > TPM_BUFSIZE) {
-			WARN(1, "%s: size overflow: %u\n", __func__, buf_size);
-			buf->flags |= TPM_BUF_INVALID;
-		}
-	} else {
-		if (buf_size != buf_size_2) {
-			WARN(1, "%s: size mismatch: %u != %u\n", __func__,
-			     buf_size, buf_size_2);
-			buf->flags |= TPM_BUF_INVALID;
-		}
-	}
-}
-
-static void __tpm_buf_reset(struct tpm_buf *buf, u16 buf_size, u16 tag,
-			    u32 ordinal)
+/**
+ * tpm_buf_reset() - Start another command without clearing the data area
+ * @buf:	An initialized TPM buffer
+ * @tag:	TPM command tag
+ * @ordinal:	A command ordinal
+ */
+void tpm_buf_reset(struct tpm_buf *buf, u16 tag, u32 ordinal)
 {
 	struct tpm_header *head = (struct tpm_header *)buf->data;
 
-	__tpm_buf_size_invariant(buf, buf_size);
-
 	if (buf->flags & TPM_BUF_INVALID)
 		return;
 
 	WARN_ON(tag != TPM_TAG_RQU_COMMAND && tag != TPM_TAG_RQU_AUTH1_COMMAND &&
 		tag != TPM_TAG_RQU_AUTH2_COMMAND && tag != TPM2_ST_NO_SESSIONS &&
-		tag != TPM2_ST_SESSIONS && tag != 0);
+		tag != TPM2_ST_SESSIONS);
 
 	buf->flags = 0;
 	buf->length = sizeof(*head);
-	buf->capacity = buf_size - sizeof(*buf);
 	buf->handles = 0;
 	head->tag = cpu_to_be16(tag);
 	head->length = cpu_to_be32(sizeof(*head));
 	head->ordinal = cpu_to_be32(ordinal);
 }
-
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
+EXPORT_SYMBOL_GPL(tpm_buf_reset);
 
 /**
  * tpm_buf_init() - Initialize a TPM command
  * @buf:	A &tpm_buf
- * @buf_size:	Size of the buffer.
  * @tag:	TPM command tag
  * @ordinal:	A command ordinal
  */
-void tpm_buf_init(struct tpm_buf *buf, u16 buf_size, u16 tag, u32 ordinal)
+void tpm_buf_init(struct tpm_buf *buf, u16 tag, u32 ordinal)
 {
-	memset(buf, 0, buf_size);
-	__tpm_buf_reset(buf, buf_size, tag, ordinal);
+	memset(buf, 0, sizeof(*buf));
+	tpm_buf_reset(buf, tag, ordinal);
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
-/**
- * tpm_buf_reset() - Re-initialize a TPM command
- * @buf:	A &tpm_buf
- * @tag:	TPM command tag
- * @ordinal:	A command ordinal
- */
-void tpm_buf_reset(struct tpm_buf *buf, u16 tag, u32 ordinal)
-{
-	u16 buf_size = buf->capacity + sizeof(*buf);
-
-	__tpm_buf_reset(buf, buf_size, tag, ordinal);
-}
-EXPORT_SYMBOL_GPL(tpm_buf_reset);
-
-/**
- * tpm_buf_length() - Return the number of bytes consumed by the data
- * @buf:	A &tpm_buf
- *
- * Return: The number of bytes consumed by the buffer
- */
-u16 tpm_buf_length(struct tpm_buf *buf)
-{
-	return buf->length;
-}
-EXPORT_SYMBOL_GPL(tpm_buf_length);
-
 /**
  * tpm_buf_append() - Append data to an initialized buffer
  * @buf:	A &tpm_buf
  * @new_data:	A data blob
  * @new_length:	Size of the appended data
  */
-void tpm_buf_append(struct tpm_buf *buf, const u8 *new_data, u16 new_length)
+void tpm_buf_append(struct tpm_buf *buf, const void *new_data, size_t new_length)
 {
-	u32 total_length = (u32)buf->length + (u32)new_length;
-
-	if (buf->flags & TPM_BUF_INVALID)
+	if (!new_length || (buf->flags & TPM_BUF_INVALID))
 		return;
 
-	if (total_length > (u32)buf->capacity) {
+	if (range_overflows_t(size_t, buf->length, new_length, sizeof(buf->data))) {
 		WARN(1, "tpm_buf: write overflow\n");
 		buf->flags |= TPM_BUF_INVALID;
 		return;
@@ -133,17 +63,13 @@ void tpm_buf_append(struct tpm_buf *buf, const u8 *new_data, u16 new_length)
 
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
 
 void tpm_buf_append_u8(struct tpm_buf *buf, const u8 value)
 {
-	tpm_buf_append(buf, &value, 1);
+	tpm_buf_append(buf, &value, sizeof(value));
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_u8);
 
@@ -151,7 +77,7 @@ void tpm_buf_append_u16(struct tpm_buf *buf, const u16 value)
 {
 	__be16 value2 = cpu_to_be16(value);
 
-	tpm_buf_append(buf, (u8 *)&value2, 2);
+	tpm_buf_append(buf, &value2, sizeof(value2));
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_u16);
 
@@ -159,33 +85,10 @@ void tpm_buf_append_u32(struct tpm_buf *buf, const u32 value)
 {
 	__be32 value2 = cpu_to_be32(value);
 
-	tpm_buf_append(buf, (u8 *)&value2, 4);
+	tpm_buf_append(buf, &value2, sizeof(value2));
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
diff --git a/drivers/char/tpm/tpm-chip.c b/drivers/char/tpm/tpm-chip.c
index 10da8df4c68a..c3d93c521076 100644
--- a/drivers/char/tpm/tpm-chip.c
+++ b/drivers/char/tpm/tpm-chip.c
@@ -173,7 +173,7 @@ EXPORT_SYMBOL_GPL(tpm_try_get_ops);
  */
 void tpm_put_ops(struct tpm_chip *chip)
 {
-	memzero_explicit(chip->buf, sizeof(chip->buf));
+	memzero_explicit(&chip->buf, sizeof(chip->buf));
 	tpm_chip_stop(chip);
 	mutex_unlock(&chip->tpm_mutex);
 	up_read(&chip->ops_sem);
diff --git a/drivers/char/tpm/tpm-interface.c b/drivers/char/tpm/tpm-interface.c
index e52d580d49bc..0e9a4a3e2fc8 100644
--- a/drivers/char/tpm/tpm-interface.c
+++ b/drivers/char/tpm/tpm-interface.c
@@ -322,7 +322,7 @@ ssize_t tpm_transmit_cmd(struct tpm_chip *chip, size_t min_rsp_body_length, cons
 			return rc;
 	}
 
-	len = tpm_transmit(chip, buf->data, buf->capacity);
+	len = tpm_transmit(chip, buf->data, sizeof(buf->data));
 	if (len < 0) {
 		rc = len;
 		goto out;
diff --git a/drivers/char/tpm/tpm-sysfs.c b/drivers/char/tpm/tpm-sysfs.c
index 4917b3390869..1ca8151db2c3 100644
--- a/drivers/char/tpm/tpm-sysfs.c
+++ b/drivers/char/tpm/tpm-sysfs.c
@@ -46,7 +46,7 @@ static ssize_t pubek_show(struct device *dev, struct device_attribute *attr,
 		return 0;
 
 	tpm_buf = tpm_chip_buf(chip);
-	tpm_buf_init(tpm_buf, TPM_BUFSIZE, TPM_TAG_RQU_COMMAND, TPM_ORD_READPUBEK);
+	tpm_buf_init(tpm_buf, TPM_TAG_RQU_COMMAND, TPM_ORD_READPUBEK);
 	tpm_buf_append(tpm_buf, anti_replay, sizeof(anti_replay));
 
 	if (tpm_transmit_cmd(chip, READ_PUBEK_RESULT_MIN_BODY_SIZE, "TPM_ReadPubek")) {
diff --git a/drivers/char/tpm/tpm.h b/drivers/char/tpm/tpm.h
index 8f29cd49aaf1..99fd6ffc7478 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -60,10 +60,18 @@ extern const struct file_operations tpmrm_fops;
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
diff --git a/drivers/char/tpm/tpm1-cmd.c b/drivers/char/tpm/tpm1-cmd.c
index 7633c13e4933..b74d9eb323a6 100644
--- a/drivers/char/tpm/tpm1-cmd.c
+++ b/drivers/char/tpm/tpm1-cmd.c
@@ -321,7 +321,7 @@ static int tpm1_startup(struct tpm_chip *chip)
 
 	dev_info(&chip->dev, "starting up the TPM manually\n");
 
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM_TAG_RQU_COMMAND, TPM_ORD_STARTUP);
+	tpm_buf_init(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_STARTUP);
 	tpm_buf_append_u16(buf, TPM_ST_CLEAR);
 	return tpm_transmit_cmd(chip, 0, "TPM_Startup");
 }
@@ -449,7 +449,7 @@ int tpm1_pcr_extend(struct tpm_chip *chip, u32 pcr_idx, const u8 *hash)
 {
 	struct tpm_buf *buf = tpm_chip_buf(chip);
 
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM_TAG_RQU_COMMAND, TPM_ORD_PCR_EXTEND);
+	tpm_buf_init(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_PCR_EXTEND);
 	tpm_buf_append_u32(buf, pcr_idx);
 	tpm_buf_append(buf, hash, TPM_DIGEST_SIZE);
 
@@ -462,7 +462,7 @@ ssize_t tpm1_getcap(struct tpm_chip *chip, u32 subcap_id, cap_t *cap,
 	struct tpm_buf *buf = tpm_chip_buf(chip);
 	int rc;
 
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM_TAG_RQU_COMMAND, TPM_ORD_GET_CAP);
+	tpm_buf_init(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_GET_CAP);
 
 	if (subcap_id == TPM_CAP_VERSION_1_1 ||
 	    subcap_id == TPM_CAP_VERSION_1_2) {
@@ -507,7 +507,7 @@ int tpm1_get_random(struct tpm_chip *chip, u8 *dest, size_t max)
 	u32 recd;
 	int rc;
 
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM_TAG_RQU_COMMAND, TPM_ORD_GET_RANDOM);
+	tpm_buf_init(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_GET_RANDOM);
 
 	do {
 		tpm_buf_append_u32(buf, num_bytes);
@@ -548,7 +548,7 @@ int tpm1_pcr_read(struct tpm_chip *chip, u32 pcr_idx, u8 *res_buf)
 	struct tpm_buf *buf = tpm_chip_buf(chip);
 	int rc;
 
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM_TAG_RQU_COMMAND, TPM_ORD_PCR_READ);
+	tpm_buf_init(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_PCR_READ);
 	tpm_buf_append_u32(buf, pcr_idx);
 
 	rc = tpm_transmit_cmd(chip, TPM_DIGEST_SIZE, "TPM_PcrRead");
@@ -574,7 +574,7 @@ static int tpm1_continue_selftest(struct tpm_chip *chip)
 {
 	struct tpm_buf *buf = tpm_chip_buf(chip);
 
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM_TAG_RQU_COMMAND, TPM_ORD_CONTINUE_SELFTEST);
+	tpm_buf_init(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_CONTINUE_SELFTEST);
 	return tpm_transmit_cmd(chip, 0, "TPM_ContinueSelfTest");
 }
 
@@ -696,7 +696,7 @@ int tpm1_pm_suspend(struct tpm_chip *chip, u32 tpm_suspend_pcr)
 	if (tpm_suspend_pcr)
 		rc = tpm1_pcr_extend(chip, tpm_suspend_pcr, dummy_hash);
 
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM_TAG_RQU_COMMAND, TPM_ORD_SAVESTATE);
+	tpm_buf_init(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_SAVESTATE);
 
 	/* now do the actual savestate */
 	for (try = 0; try < TPM_RETRY; try++) {
diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index f044a8115559..bea271b2a062 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -131,15 +131,14 @@ int tpm2_pcr_read(struct tpm_chip *chip, u32 pcr_idx,
 		expected_digest_size = chip->allocated_banks[i].digest_size;
 	}
 
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_NO_SESSIONS, TPM2_CC_PCR_READ);
+	tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_PCR_READ);
 
 	pcr_select[pcr_idx >> 3] = 1 << (pcr_idx & 0x7);
 
 	tpm_buf_append_u32(buf, 1);
 	tpm_buf_append_u16(buf, digest->alg_id);
 	tpm_buf_append_u8(buf, TPM2_PCR_SELECT_MIN);
-	tpm_buf_append(buf, (const unsigned char *)pcr_select,
-		       sizeof(pcr_select));
+	tpm_buf_append(buf, pcr_select, sizeof(pcr_select));
 
 	rc = tpm_transmit_cmd(chip, 0, "TPM2_PCR_Read");
 	if (rc)
@@ -180,7 +179,7 @@ int tpm2_pcr_extend(struct tpm_chip *chip, u32 pcr_idx,
 			return rc;
 	}
 
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_SESSIONS, TPM2_CC_PCR_EXTEND);
+	tpm_buf_init(buf, TPM2_ST_SESSIONS, TPM2_CC_PCR_EXTEND);
 
 	if (!disable_pcr_integrity) {
 		__be32 pcr_idx_be = cpu_to_be32(pcr_idx);
@@ -198,7 +197,7 @@ int tpm2_pcr_extend(struct tpm_chip *chip, u32 pcr_idx,
 
 	for (i = 0; i < chip->nr_allocated_banks; i++) {
 		tpm_buf_append_u16(buf, digests[i].alg_id);
-		tpm_buf_append(buf, (const unsigned char *)&digests[i].digest,
+		tpm_buf_append(buf, digests[i].digest,
 			       chip->allocated_banks[i].digest_size);
 	}
 
@@ -238,7 +237,7 @@ int tpm2_get_random(struct tpm_chip *chip, u8 *dest, size_t max)
 		return err;
 
 	tag = tpm2_chip_auth(chip) ? TPM2_ST_SESSIONS : TPM2_ST_NO_SESSIONS;
-	tpm_buf_init(buf, TPM_BUFSIZE, tag, TPM2_CC_GET_RANDOM);
+	tpm_buf_init(buf, tag, TPM2_CC_GET_RANDOM);
 
 	for (;;) {
 		if (tag == TPM2_ST_SESSIONS)
@@ -294,7 +293,7 @@ void tpm2_flush_context(struct tpm_chip *chip, u32 handle)
 {
 	struct tpm_buf *buf = tpm_chip_buf(chip);
 
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_NO_SESSIONS, TPM2_CC_FLUSH_CONTEXT);
+	tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_FLUSH_CONTEXT);
 	tpm_buf_append_u32(buf, handle);
 
 	tpm_transmit_cmd(chip, 0, "TPM2_FlushContext");
@@ -319,7 +318,7 @@ ssize_t tpm2_get_tpm_pt(struct tpm_chip *chip, u32 property_id,  u32 *value,
 	struct tpm2_get_cap_out *out;
 	int rc;
 
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_NO_SESSIONS, TPM2_CC_GET_CAPABILITY);
+	tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_GET_CAPABILITY);
 	tpm_buf_append_u32(buf, TPM2_CAP_TPM_PROPERTIES);
 	tpm_buf_append_u32(buf, property_id);
 	tpm_buf_append_u32(buf, 1);
@@ -356,7 +355,7 @@ void tpm2_shutdown(struct tpm_chip *chip, u16 shutdown_type)
 {
 	struct tpm_buf *buf = tpm_chip_buf(chip);
 
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_NO_SESSIONS, TPM2_CC_SHUTDOWN);
+	tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_SHUTDOWN);
 	tpm_buf_append_u16(buf, shutdown_type);
 	tpm_transmit_cmd(chip, 0, "TPM2_Shutdown");
 }
@@ -381,7 +380,7 @@ static int tpm2_do_selftest(struct tpm_chip *chip)
 	int rc;
 
 	for (full = 0; full < 2; full++) {
-		tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_NO_SESSIONS, TPM2_CC_SELF_TEST);
+		tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_SELF_TEST);
 		tpm_buf_append_u8(buf, full);
 		rc = tpm_transmit_cmd(chip, 0, "TPM2_SelfTest");
 		if (rc == TPM2_RC_TESTING)
@@ -411,7 +410,7 @@ int tpm2_probe(struct tpm_chip *chip)
 	struct tpm_header *out;
 	int rc;
 
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_NO_SESSIONS, TPM2_CC_GET_CAPABILITY);
+	tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_GET_CAPABILITY);
 	tpm_buf_append_u32(buf, TPM2_CAP_TPM_PROPERTIES);
 	tpm_buf_append_u32(buf, TPM_PT_TOTAL_COMMANDS);
 	tpm_buf_append_u32(buf, 1);
@@ -469,7 +468,7 @@ ssize_t tpm2_get_pcr_allocation(struct tpm_chip *chip)
 	u32 nr_possible_banks;
 	int i, j, rc;
 
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_NO_SESSIONS, TPM2_CC_GET_CAPABILITY);
+	tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_GET_CAPABILITY);
 	tpm_buf_append_u32(buf, TPM2_CAP_PCRS);
 	tpm_buf_append_u32(buf, 0);
 	tpm_buf_append_u32(buf, 1);
@@ -542,7 +541,7 @@ static int tpm2_get_cc_attrs_tbl(struct tpm_chip *chip)
 		goto out;
 	}
 
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_NO_SESSIONS, TPM2_CC_GET_CAPABILITY);
+	tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_GET_CAPABILITY);
 	tpm_buf_append_u32(buf, TPM2_CAP_COMMANDS);
 	tpm_buf_append_u32(buf, TPM2_CC_FIRST);
 	tpm_buf_append_u32(buf, nr_commands);
@@ -595,7 +594,7 @@ static int tpm2_startup(struct tpm_chip *chip)
 
 	dev_info(&chip->dev, "starting up the TPM manually\n");
 
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_NO_SESSIONS, TPM2_CC_STARTUP);
+	tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_STARTUP);
 	tpm_buf_append_u16(buf, TPM2_SU_CLEAR);
 	return tpm_transmit_cmd(chip, 0, "TPM2_Startup");
 }
@@ -717,7 +716,7 @@ int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 		return sizeof(u32);
 	}
 
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_NO_SESSIONS, TPM2_CC_READ_PUBLIC);
+	tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_READ_PUBLIC);
 	tpm_buf_append_u32(buf, handle);
 
 	rc = tpm_transmit_cmd(chip, 0, "TPM2_ReadPublic");
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 06cc6d1bba25..79dcf5bd6894 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -856,7 +856,7 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 	auth->session = TPM_HEADER_SIZE;
 	auth->salted = true;
 
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_NO_SESSIONS, TPM2_CC_START_AUTH_SESS);
+	tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_START_AUTH_SESS);
 	/* salt key handle */
 	tpm_buf_append_u32(buf, null_key);
 	/* bind key handle */
@@ -1151,85 +1151,73 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
 			       u32 *handle, u8 *name)
 {
-	struct tpm_buf *template __free(kfree) = NULL;
-	struct tpm_buf *buf = tpm_chip_buf(chip);
-	int rc;
-
-	template = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!template)
-		return -ENOMEM;
-
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_SESSIONS, TPM2_CC_CREATE_PRIMARY);
-	tpm_buf_init_sized(template, TPM_BUFSIZE);
-
 	/*
-	 * create the template.  Note: in order for userspace to
-	 * verify the security of the system, it will have to create
-	 * and certify this NULL primary, meaning all the template
-	 * parameters will have to be identical, so conform exactly to
-	 * the TCG TPM v2.0 Provisioning Guidance for the SRK ECC
-	 * key H template (H has zero size unique points)
+	 * User space must be able to recreate and certify the NULL primary.
+	 * Follow TCG TPM v2.0 Provisioning Guidance for the SRK ECC key H
+	 * template (H has zero size unique points).
 	 */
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
+		__be16 outside_info_size;
+		__be32 creation_pcr_count;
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
+	struct tpm_buf *buf = tpm_chip_buf(chip);
+	int rc;
 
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
+	tpm_buf_init(buf, TPM2_ST_SESSIONS, TPM2_CC_CREATE_PRIMARY);
 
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
+	tpm_buf_append(buf, &body, sizeof(body));
 
 	rc = tpm_transmit_cmd(chip, 0, "TPM2_CreatePrimary");
 
diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
index 3454a372ed80..74f62df91048 100644
--- a/drivers/char/tpm/tpm2-space.c
+++ b/drivers/char/tpm/tpm2-space.c
@@ -63,7 +63,7 @@ int tpm2_load_context(struct tpm_chip *chip, const u8 *buf,
 	unsigned int body_size;
 	int rc;
 
-	tpm_buf_init(tbuf, TPM_BUFSIZE, TPM2_ST_NO_SESSIONS, TPM2_CC_CONTEXT_LOAD);
+	tpm_buf_init(tbuf, TPM2_ST_NO_SESSIONS, TPM2_CC_CONTEXT_LOAD);
 
 	ctx = (const struct tpm2_context *)&buf[*offset];
 	body_size = sizeof(*ctx) + be16_to_cpu(ctx->blob_size);
@@ -108,7 +108,7 @@ int tpm2_save_context(struct tpm_chip *chip, u32 handle, u8 *buf,
 	unsigned int body_size;
 	int rc;
 
-	tpm_buf_init(tbuf, TPM_BUFSIZE, TPM2_ST_NO_SESSIONS, TPM2_CC_CONTEXT_SAVE);
+	tpm_buf_init(tbuf, TPM2_ST_NO_SESSIONS, TPM2_CC_CONTEXT_SAVE);
 	tpm_buf_append_u32(tbuf, handle);
 
 	rc = tpm_transmit_cmd(chip, 0, NULL);
diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index df6dad40f404..6bb7e098e004 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -401,9 +401,9 @@ static int vtpm_proxy_request_locality(struct tpm_chip *chip, int locality)
 	int rc;
 
 	if (chip->flags & TPM_CHIP_FLAG_TPM2)
-		tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_SESSIONS, TPM2_CC_SET_LOCALITY);
+		tpm_buf_init(buf, TPM2_ST_SESSIONS, TPM2_CC_SET_LOCALITY);
 	else
-		tpm_buf_init(buf, TPM_BUFSIZE, TPM_TAG_RQU_COMMAND, TPM_ORD_SET_LOCALITY);
+		tpm_buf_init(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_SET_LOCALITY);
 
 	tpm_buf_append_u8(buf, locality);
 
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index 98be3fcff836..38dc9814635d 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -126,7 +126,7 @@ struct tpm_chip {
 	struct hwrng hwrng;
 
 	struct mutex tpm_mutex;	/* tpm is processing */
-	u8 buf[TPM_BUFSIZE] __aligned(__alignof__(struct tpm_buf));
+	struct tpm_buf buf;
 
 	unsigned long timeout_a; /* jiffies */
 	unsigned long timeout_b; /* jiffies */
@@ -180,7 +180,7 @@ struct tpm_chip {
  */
 static inline struct tpm_buf *tpm_chip_buf(struct tpm_chip *chip)
 {
-	return (struct tpm_buf *)chip->buf;
+	return &chip->buf;
 }
 
 static inline enum tpm2_mso_type tpm2_handle_mso(u32 handle)
diff --git a/include/linux/tpm_buf.h b/include/linux/tpm_buf.h
index 5192b8bed245..656e02ca13e6 100644
--- a/include/linux/tpm_buf.h
+++ b/include/linux/tpm_buf.h
@@ -23,31 +23,30 @@
 
 #include <linux/types.h>
 #include <linux/bits.h>
+#include <linux/tpm_command.h>
 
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
 	u16 length;
-	u16 capacity;
-	u8 data[];
+	u8 data[TPM_BUFSIZE];
 };
 
-void tpm_buf_init(struct tpm_buf *buf, u16 buf_size, u16 tag, u32 ordinal);
+void tpm_buf_init(struct tpm_buf *buf, u16 tag, u32 ordinal);
 void tpm_buf_reset(struct tpm_buf *buf, u16 tag, u32 ordinal);
-u16 tpm_buf_length(struct tpm_buf *buf);
-void tpm_buf_append(struct tpm_buf *buf, const u8 *new_data, u16 new_length);
+
+static inline u16 tpm_buf_length(const struct tpm_buf *buf)
+{
+	return buf->length;
+}
+
+void tpm_buf_append(struct tpm_buf *buf, const void *new_data, size_t new_length);
 void tpm_buf_append_u8(struct tpm_buf *buf, const u8 value);
 void tpm_buf_append_u16(struct tpm_buf *buf, const u16 value);
 void tpm_buf_append_u32(struct tpm_buf *buf, const u32 value);
@@ -55,6 +54,5 @@ bool __must_check tpm_buf_read_u16(const struct tpm_buf *buf, off_t *offset,
 				   u16 *value);
 bool __must_check tpm_buf_read_u32(const struct tpm_buf *buf, off_t *offset,
 				   u32 *value);
-void tpm_buf_append_handle(struct tpm_buf *buf, u32 handle);
 
 #endif
diff --git a/security/keys/trusted-keys/trusted_tpm1.c b/security/keys/trusted-keys/trusted_tpm1.c
index a757231f4d28..0e1b568fdeef 100644
--- a/security/keys/trusted-keys/trusted_tpm1.c
+++ b/security/keys/trusted-keys/trusted_tpm1.c
@@ -361,7 +361,7 @@ static int osap(struct tpm_buf *tb, struct osapsess *s,
 	if (ret)
 		return ret;
 
-	tpm_buf_init(tb, TPM_BUFSIZE, TPM_TAG_RQU_COMMAND, TPM_ORD_OSAP);
+	tpm_buf_init(tb, TPM_TAG_RQU_COMMAND, TPM_ORD_OSAP);
 	tpm_buf_append_u16(tb, type);
 	tpm_buf_append_u32(tb, handle);
 	tpm_buf_append(tb, ononce, TPM_NONCE_SIZE);
@@ -393,7 +393,7 @@ static int oiap(struct tpm_buf *tb, uint32_t *handle, unsigned char *nonce)
 	if (ret)
 		return ret;
 
-	tpm_buf_init(tb, TPM_BUFSIZE, TPM_TAG_RQU_COMMAND, TPM_ORD_OIAP);
+	tpm_buf_init(tb, TPM_TAG_RQU_COMMAND, TPM_ORD_OIAP);
 	ret = trusted_tpm_send("TPM_OIAP");
 	if (!ret) {
 		*handle = LOAD32(tb->data, TPM_DATA_OFFSET);
@@ -494,7 +494,7 @@ static int tpm_seal(struct tpm_buf *tb, uint16_t keytype,
 	if (ret)
 		goto out;
 
-	tpm_buf_init(tb, TPM_BUFSIZE, TPM_TAG_RQU_AUTH1_COMMAND, TPM_ORD_SEAL);
+	tpm_buf_init(tb, TPM_TAG_RQU_AUTH1_COMMAND, TPM_ORD_SEAL);
 	tpm_buf_append_u32(tb, keyhandle);
 	tpm_buf_append(tb, td->encauth, SHA1_DIGEST_SIZE);
 	tpm_buf_append_u32(tb, pcrinfosize);
@@ -591,7 +591,7 @@ static int tpm_unseal(struct tpm_buf *tb,
 	if (ret)
 		return ret;
 
-	tpm_buf_init(tb, TPM_BUFSIZE, TPM_TAG_RQU_AUTH2_COMMAND, TPM_ORD_UNSEAL);
+	tpm_buf_init(tb, TPM_TAG_RQU_AUTH2_COMMAND, TPM_ORD_UNSEAL);
 	tpm_buf_append_u32(tb, keyhandle);
 	tpm_buf_append(tb, blob, bloblen);
 	tpm_buf_append_u32(tb, authhandle1);
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 7974b99f9cf2..8a92cbf4e252 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -245,7 +245,7 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 	if (rc)
 		goto out_put;
 
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_SESSIONS, TPM2_CC_CREATE);
+	tpm_buf_init(buf, TPM2_ST_SESSIONS, TPM2_CC_CREATE);
 
 	rc = tpm_buf_append_name(chip, private->keyhandle, parent_name, parent_name_size);
 	if (rc)
@@ -400,7 +400,7 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 	if (rc)
 		return rc;
 
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_SESSIONS, TPM2_CC_LOAD);
+	tpm_buf_init(buf, TPM2_ST_SESSIONS, TPM2_CC_LOAD);
 
 	rc = tpm_buf_append_name(chip, private->keyhandle, parent_name, parent_name_size);
 	if (rc)
@@ -457,7 +457,7 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 	if (rc)
 		return rc;
 
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_SESSIONS, TPM2_CC_UNSEAL);
+	tpm_buf_init(buf, TPM2_ST_SESSIONS, TPM2_CC_UNSEAL);
 
 	rc = tpm_buf_append_name(chip, blob_handle, blob_name, blob_name_size);
 	if (rc)
-- 
2.47.3

