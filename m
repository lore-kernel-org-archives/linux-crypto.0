Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551523;
	b=wq+grK1B/OR2F7qJYztqNtUBRMvDDPFIRvFeoXTcqBX2QwcxtvYTo6gRFH0mPNSr6K7l
	 EN0Q0XqcHTHiWZxsh5Jq2BIFaCunbyHWoX+htHH+16Dm//fpmolp/0/2yRz6lGKZA+d62
	 uuPnG4BTaJblAfZHMAdX3zjpL/BZy66xLYguTV2cegX1sZT3/jIK5SLvuO0cE/JXWlMSr
	 F7ibRKCj76hksdclo0VPevAGrCRrAQYHlcroN1h08wfXbEY4FyF0kTNsxXzASDIIf7bub
	 mqpDA+uMTYHB3kLIs8GVE+W/BqNUHQSJcffvK5zFXKcL7uJhDKjroQnGhgfy3vymhpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551523;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KqstM2ZBhXpno5ekCdcCqJ46Atruqqwsuy8QWGU7+Pk=;
	b=jXL89oOhJa+SiuMbWE36gaW2Gairnmta4svIPhlaByJJ6MB5zQcKqLVmbWmpdCvb1lK5
	 WKQWN0IB0XsG5v3V+1gpycwai3ukmjJwIUbk03vpVpRmGK0mVyyBvW5oKcct2hOlxAhvS
	 0fsJXYwBXVPnSTF8ZuT8uliGimWcvlopg5QCwfZN8OwSFTrN3kqaJ7TZbl5cUfZ2pvfHa
	 tag/7JBEQidL/8bM+Rf+7WShOtlZfvi7g/J4q8uN2691k2wUUBWQo2Frblq5sZ20rddTi
	 ig1nWN/LX/UCp2pRuSctcqRN46sOFwMONCfMxlLYqIgz51uvcyecIwao+ZzEQIb7a+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZabPF/6t";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 10E41606A32C;
	Thu, 17 Dec 2026 23:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZabPF/6t
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0B2531F00AEB;
	Thu, 17 Dec 2026 23:52:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551522;
	bh=KqstM2ZBhXpno5ekCdcCqJ46Atruqqwsuy8QWGU7+Pk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZabPF/6tbbH3TQDtlNn8PHautRGLnloyjMbfmjfb4h6r1UzcSdFE3jyOOnfCmtxYF
	 +rJHEg0ZYb8h3V+G2bNl9hpPm+f74y75WRG2wmgHqRpx7dLWi/MFPAWLM8wEDGKFge
	 k1R9HBprnh+PEihrBVh9+tlxbxGp8+kluhBsxyM3i/yrb18yJgR4UiimRIyQU2Kg2W
	 mmoAo3Ja3f+TLgKQ/IS4m0GF3ND8C79OnccXr4l3PGbhX2ORd50r9DWDG2/IrwtjA4
	 NfjueeomIxVZ507PE7xBjN0Xw9jNpTZEvjIJGucAyaUa+3qf0knmkRSgi+QVpO1GRi
	 TWokvcE2dLLyA==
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
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH v5 12/38] tpm-buf: Make tpm_buf_read*() fallible
Date: Fri, 18 Dec 2026 01:50:40 +0200
Message-ID: <20261217235106.2732079-13-jarkko@kernel.org>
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

A zero-length field and a truncated length both read as zero. Return
false on truncation and leave the output and offset unchanged.

For example, reject a short TPM2_Create reply with -EIO. Limit response
decryption to the parameter area so it never includes session data.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm-buf.c                |  72 +++------
 drivers/char/tpm/tpm.h                    |  29 ++++
 drivers/char/tpm/tpm2-cmd.c               |  16 +-
 drivers/char/tpm/tpm2-sessions.c          | 172 ++++++++++++++++------
 include/linux/tpm_buf.h                   |   7 +-
 security/keys/trusted-keys/trusted_tpm2.c |  10 +-
 6 files changed, 193 insertions(+), 113 deletions(-)

diff --git a/drivers/char/tpm/tpm-buf.c b/drivers/char/tpm/tpm-buf.c
index 29d7e554b178..457595911657 100644
--- a/drivers/char/tpm/tpm-buf.c
+++ b/drivers/char/tpm/tpm-buf.c
@@ -186,62 +186,25 @@ void tpm_buf_append_handle(struct tpm_buf *buf, u32 handle)
 	buf->handles++;
 }
 
-/**
- * tpm_buf_read() - Read from a TPM buffer
- * @buf:	&tpm_buf instance
- * @offset:	offset within the buffer
- * @count:	the number of bytes to read
- * @output:	the output buffer
- */
-static void tpm_buf_read(struct tpm_buf *buf, off_t *offset, size_t count, void *output)
-{
-	off_t next_offset;
-
-	if (buf->flags & TPM_BUF_INVALID)
-		return;
-
-	next_offset = *offset + count;
-	if (next_offset > buf->length) {
-		WARN(1, "tpm_buf: read out of boundary\n");
-		buf->flags |= TPM_BUF_INVALID;
-		return;
-	}
-
-	memcpy(output, &buf->data[*offset], count);
-	*offset = next_offset;
-}
-
-/**
- * tpm_buf_read_u8() - Read 8-bit word from a TPM buffer
- * @buf:	&tpm_buf instance
- * @offset:	offset within the buffer
- *
- * Return: next 8-bit word
- */
-u8 tpm_buf_read_u8(struct tpm_buf *buf, off_t *offset)
-{
-	u8 value = 0;
-
-	tpm_buf_read(buf, offset, sizeof(value), &value);
-
-	return value;
-}
-EXPORT_SYMBOL_GPL(tpm_buf_read_u8);
-
 /**
  * tpm_buf_read_u16() - Read 16-bit word from a TPM buffer
  * @buf:	&tpm_buf instance
  * @offset:	offset within the buffer
+ * @value:	returns the 16-bit word
  *
- * Return: next 16-bit word
+ * Return: true on success, and @offset is advanced, or false if the read
+ * would cross the end of the buffer.
  */
-u16 tpm_buf_read_u16(struct tpm_buf *buf, off_t *offset)
+bool __must_check tpm_buf_read_u16(const struct tpm_buf *buf, off_t *offset,
+				   u16 *value)
 {
-	u16 value = 0;
+	__be16 value_be;
 
-	tpm_buf_read(buf, offset, sizeof(value), &value);
+	if (!tpm_buf_read(buf, offset, sizeof(value_be), &value_be))
+		return false;
 
-	return be16_to_cpu(value);
+	*value = be16_to_cpu(value_be);
+	return true;
 }
 EXPORT_SYMBOL_GPL(tpm_buf_read_u16);
 
@@ -249,16 +212,21 @@ EXPORT_SYMBOL_GPL(tpm_buf_read_u16);
  * tpm_buf_read_u32() - Read 32-bit word from a TPM buffer
  * @buf:	&tpm_buf instance
  * @offset:	offset within the buffer
+ * @value:	returns the 32-bit word
  *
- * Return: next 32-bit word
+ * Return: true on success, and @offset is advanced, or false if the read
+ * would cross the end of the buffer.
  */
-u32 tpm_buf_read_u32(struct tpm_buf *buf, off_t *offset)
+bool __must_check tpm_buf_read_u32(const struct tpm_buf *buf, off_t *offset,
+				   u32 *value)
 {
-	u32 value = 0;
+	__be32 value_be;
 
-	tpm_buf_read(buf, offset, sizeof(value), &value);
+	if (!tpm_buf_read(buf, offset, sizeof(value_be), &value_be))
+		return false;
 
-	return be32_to_cpu(value);
+	*value = be32_to_cpu(value_be);
+	return true;
 }
 EXPORT_SYMBOL_GPL(tpm_buf_read_u32);
 
diff --git a/drivers/char/tpm/tpm.h b/drivers/char/tpm/tpm.h
index 6fc695799480..8f29cd49aaf1 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -22,6 +22,7 @@
 #include <linux/delay.h>
 #include <linux/hex.h>
 #include <linux/mutex.h>
+#include <linux/overflow.h>
 #include <linux/sched.h>
 #include <linux/platform_device.h>
 #include <linux/io.h>
@@ -72,6 +73,34 @@ static inline void tpm_buf_append_empty_auth(struct tpm_buf *buf, u32 handle)
 	tpm_buf_append_u16(buf, 0);		/* hmac len */
 }
 
+/**
+ * tpm_buf_read() - Read from a TPM buffer
+ * @buf:	&tpm_buf instance
+ * @offset:	offset within the buffer
+ * @count:	the number of bytes to read
+ * @output:	the output buffer
+ *
+ * Return: true on success, and @offset is advanced by @count bytes, or false
+ * if the read would cross the end of the buffer.
+ */
+static inline bool __must_check tpm_buf_read(const struct tpm_buf *buf,
+					     off_t *offset, size_t count,
+					     void *output)
+{
+	if (range_end_overflows_t(size_t, *offset, count, buf->length))
+		return false;
+
+	memcpy(output, &buf->data[*offset], count);
+	*offset += count;
+	return true;
+}
+
+static inline bool __must_check tpm_buf_read_u8(const struct tpm_buf *buf,
+						off_t *offset, u8 *value)
+{
+	return tpm_buf_read(buf, offset, sizeof(*value), value);
+}
+
 int tpm1_pm_suspend(struct tpm_chip *chip, u32 tpm_suspend_pcr);
 int tpm1_auto_startup(struct tpm_chip *chip);
 int tpm1_do_selftest(struct tpm_chip *chip);
diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index 0e545b8ddcc1..0a5830b26177 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -709,6 +709,7 @@ int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 	u32 mso = tpm2_handle_mso(handle);
 	off_t offset = TPM_HEADER_SIZE;
 	int rc, name_size_alg;
+	u16 size;
 
 	if (mso != TPM2_MSO_PERSISTENT && mso != TPM2_MSO_VOLATILE &&
 	    mso != TPM2_MSO_NVRAM) {
@@ -724,7 +725,10 @@ int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 		return tpm_ret_to_err(rc);
 
 	/* Skip TPMT_PUBLIC: */
-	offset += tpm_buf_read_u16(buf, &offset);
+	if (!tpm_buf_read_u16(buf, &offset, &size))
+		return -EIO;
+
+	offset += size;
 
 	/*
 	 * Ensure space for the length field of TPM2B_NAME and hashAlg field of
@@ -733,18 +737,20 @@ int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 	if (offset + 4 > tpm_buf_length(buf))
 		return -EIO;
 
-	rc = tpm_buf_read_u16(buf, &offset);
+	if (!tpm_buf_read_u16(buf, &offset, &size))
+		return -EIO;
+
 	name_size_alg = name_size(&buf->data[offset]);
 	if (name_size_alg < 0)
 		return name_size_alg;
 
-	if (rc != name_size_alg)
+	if (size != name_size_alg)
 		return -EIO;
 
-	if (offset + rc > tpm_buf_length(buf))
+	if (offset + size > tpm_buf_length(buf))
 		return -EIO;
 
-	memcpy(name, &buf->data[offset], rc);
+	memcpy(name, &buf->data[offset], size);
 	return name_size_alg;
 }
 EXPORT_SYMBOL_GPL(tpm2_read_public);
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index f364056eb45b..38f5c55b5f96 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -487,21 +487,41 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	}
 	offset_s += handles * sizeof(u32);
 
-	val = tpm_buf_read_u32(buf, &offset_s);
+	if (!tpm_buf_read_u32(buf, &offset_s, &val)) {
+		ret = -EIO;
+		goto err;
+	}
+
 	/* point offset_p to the start of the parameters */
 	offset_p = offset_s + val;
 	for (i = 1; offset_s < offset_p; i++) {
-		u32 handle = tpm_buf_read_u32(buf, &offset_s);
+		u32 handle;
 		u16 len;
 		u8 a;
 
+		if (!tpm_buf_read_u32(buf, &offset_s, &handle)) {
+			ret = -EIO;
+			goto err;
+		}
+
 		/* nonce (already in auth) */
-		len = tpm_buf_read_u16(buf, &offset_s);
+		if (!tpm_buf_read_u16(buf, &offset_s, &len)) {
+			ret = -EIO;
+			goto err;
+		}
+
 		offset_s += len;
 
-		a = tpm_buf_read_u8(buf, &offset_s);
+		if (!tpm_buf_read_u8(buf, &offset_s, &a)) {
+			ret = -EIO;
+			goto err;
+		}
+
+		if (!tpm_buf_read_u16(buf, &offset_s, &len)) {
+			ret = -EIO;
+			goto err;
+		}
 
-		len = tpm_buf_read_u16(buf, &offset_s);
 		if (handle == auth->handle && auth->attrs == a) {
 			hmac = &buf->data[offset_s];
 			/*
@@ -535,7 +555,11 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 			  auth->tpm_nonce, AES_KEY_BYTES + AES_BLOCK_SIZE,
 			  auth->scratch);
 
-		len = tpm_buf_read_u16(buf, &offset_p);
+		if (!tpm_buf_read_u16(buf, &offset_p, &len)) {
+			ret = -EIO;
+			goto err;
+		}
+
 		aes_prepareenckey(&auth->aes_key, auth->scratch, AES_KEY_BYTES);
 		aescfb_encrypt(&auth->aes_key, &buf->data[offset_p],
 			       &buf->data[offset_p], len,
@@ -588,7 +612,10 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 	struct hmac_sha256_ctx hctx;
 	off_t offset_s, offset_p;
 	struct sha256_ctx sctx;
-	int parm_len, len, i;
+	u8 session_attrs;
+	u32 parm_len;
+	u16 len;
+	int i;
 
 	if (rc)
 		goto out;
@@ -602,26 +629,39 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 	}
 
 	offset_s = TPM_HEADER_SIZE + (auth->has_rhandle ? sizeof(u32) : 0);
-	parm_len = tpm_buf_read_u32(buf, &offset_s);
+	if (!tpm_buf_read_u32(buf, &offset_s, &parm_len) ||
+	    parm_len > tpm_buf_length(buf) - offset_s)
+		goto out;
+
 	offset_p = offset_s;
 	offset_s += parm_len;
 	/* skip over any sessions before ours */
 	for (i = 0; i < auth->session - 1; i++) {
-		len = tpm_buf_read_u16(buf, &offset_s);
+		if (!tpm_buf_read_u16(buf, &offset_s, &len))
+			goto out;
+
 		offset_s += len + 1;
-		len = tpm_buf_read_u16(buf, &offset_s);
+		if (!tpm_buf_read_u16(buf, &offset_s, &len))
+			goto out;
+
 		offset_s += len;
 	}
 	/* TPM nonce */
-	len = tpm_buf_read_u16(buf, &offset_s);
+	if (!tpm_buf_read_u16(buf, &offset_s, &len))
+		goto out;
+
 	if (offset_s + len > tpm_buf_length(buf))
 		goto out;
 	if (len != SHA256_DIGEST_SIZE)
 		goto out;
 	memcpy(auth->tpm_nonce, &buf->data[offset_s], len);
 	offset_s += len;
-	tpm_buf_read_u8(buf, &offset_s);
-	len = tpm_buf_read_u16(buf, &offset_s);
+	if (!tpm_buf_read_u8(buf, &offset_s, &session_attrs))
+		goto out;
+
+	if (!tpm_buf_read_u16(buf, &offset_s, &len))
+		goto out;
+
 	if (offset_s + len != tpm_buf_length(buf))
 		goto out;
 	if (len != SHA256_DIGEST_SIZE)
@@ -662,8 +702,9 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 			  auth->our_nonce, AES_KEY_BYTES + AES_BLOCK_SIZE,
 			  auth->scratch);
 
-		len = tpm_buf_read_u16(buf, &offset_p);
-		if (offset_p + len > tpm_buf_length(buf)) {
+		if (parm_len < sizeof(len) ||
+		    !tpm_buf_read_u16(buf, &offset_p, &len) ||
+		    len > parm_len - sizeof(len)) {
 			rc = -EINVAL;
 			goto out;
 		}
@@ -717,7 +758,7 @@ static int tpm2_parse_start_auth_session(struct tpm2_auth *auth,
 	struct tpm_header *head = (struct tpm_header *)buf->data;
 	u32 tot_len = be32_to_cpu(head->length);
 	off_t offset = TPM_HEADER_SIZE;
-	u32 val;
+	u16 val;
 
 	/* we're starting after the header so adjust the length */
 	tot_len -= TPM_HEADER_SIZE;
@@ -726,8 +767,12 @@ static int tpm2_parse_start_auth_session(struct tpm2_auth *auth,
 	if (tot_len != 4 + 2 + sizeof(auth->tpm_nonce))
 		return -EINVAL;
 
-	auth->handle = tpm_buf_read_u32(buf, &offset);
-	val = tpm_buf_read_u16(buf, &offset);
+	if (!tpm_buf_read_u32(buf, &offset, &auth->handle))
+		return -EIO;
+
+	if (!tpm_buf_read_u16(buf, &offset, &val))
+		return -EIO;
+
 	if (val != sizeof(auth->tpm_nonce))
 		return -EINVAL;
 	memcpy(auth->tpm_nonce, &buf->data[offset], sizeof(auth->tpm_nonce));
@@ -892,18 +937,20 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 	off_t offset_r = TPM_HEADER_SIZE, offset_t;
 	u32 total_len = be32_to_cpu(head->length);
 	u8 resp_name[TPM2_NULL_NAME_SIZE];
-	u32 val, param_len, keyhandle;
+	u32 val32, param_len, keyhandle;
 	const u8 *ec_x, *ec_y;
-	u16 len;
+	int rc = -EIO;
+	u16 val, len;
 
-	if (tpm_buf_length(buf) < TPM_HEADER_SIZE + 4)
+	if (!tpm_buf_read_u32(buf, &offset_r, &keyhandle))
 		return -EIO;
-	keyhandle = tpm_buf_read_u32(buf, &offset_r);
-	if (total_len < TPM_HEADER_SIZE + 8 || total_len > tpm_buf_length(buf))
-		goto err_inval;
-	param_len = tpm_buf_read_u32(buf, &offset_r);
-	if (param_len > total_len - TPM_HEADER_SIZE - 8)
+
+	if (!tpm_buf_read_u32(buf, &offset_r, &param_len))
+		goto err;
+	if (total_len < TPM_HEADER_SIZE + 8 ||
+	    param_len > total_len - TPM_HEADER_SIZE - 8)
 		goto err_inval;
+
 	/*
 	 * param_len doesn't include the header, but all the other
 	 * lengths and offsets do, so add it to parm len to make
@@ -911,74 +958,93 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 	 */
 	param_len += TPM_HEADER_SIZE;
 
-	len = tpm_buf_read_u16(buf, &offset_r);
+	if (!tpm_buf_read_u16(buf, &offset_r, &len))
+		goto err;
 	offset_t = offset_r;
 	offset_r += len;
 	if (offset_r > param_len || offset_r > tpm_buf_length(buf))
 		goto err_inval;
 
+	/*
+	 * Now we have the public area, compute the name of the object.
+	 */
 	put_unaligned_be16(TPM_ALG_SHA256, resp_name);
 	sha256(&buf->data[offset_t], len, resp_name + 2);
 
 	/* validate the public key */
-	val = tpm_buf_read_u16(buf, &offset_t);
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
 
 	/* key type (must be what we asked for) */
 	if (val != TPM_ALG_ECC)
 		goto err_inval;
-	val = tpm_buf_read_u16(buf, &offset_t);
+
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
 
 	/* name algorithm */
 	if (val != TPM_ALG_SHA256)
 		goto err_inval;
-	val = tpm_buf_read_u32(buf, &offset_t);
+
+	if (!tpm_buf_read_u32(buf, &offset_t, &val32))
+		goto err;
 
 	/* object properties */
-	if (val != TPM2_OA_NULL_KEY)
+	if (val32 != TPM2_OA_NULL_KEY)
 		goto err_inval;
 
 	/* auth policy (empty) */
-	val = tpm_buf_read_u16(buf, &offset_t);
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
 	if (val != 0)
 		goto err_inval;
 
 	/* symmetric key parameters */
-	val = tpm_buf_read_u16(buf, &offset_t);
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
 	if (val != TPM_ALG_AES)
 		goto err_inval;
 
 	/* symmetric key length */
-	val = tpm_buf_read_u16(buf, &offset_t);
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
 	if (val != AES_KEY_BITS)
 		goto err_inval;
 
 	/* symmetric encryption scheme */
-	val = tpm_buf_read_u16(buf, &offset_t);
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
 	if (val != TPM_ALG_CFB)
 		goto err_inval;
 
 	/* signing scheme */
-	val = tpm_buf_read_u16(buf, &offset_t);
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
 	if (val != TPM_ALG_NULL)
 		goto err_inval;
 
 	/* ECC Curve */
-	val = tpm_buf_read_u16(buf, &offset_t);
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
 	if (val != TPM2_ECC_NIST_P256)
 		goto err_inval;
 
 	/* KDF Scheme */
-	val = tpm_buf_read_u16(buf, &offset_t);
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
 	if (val != TPM_ALG_NULL)
 		goto err_inval;
 
 	/* extract public key (x and y points) */
-	val = tpm_buf_read_u16(buf, &offset_t);
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
 	if (val != EC_PT_SZ || offset_t + val > offset_r)
 		goto err_inval;
 	ec_x = &buf->data[offset_t];
 	offset_t += val;
-	val = tpm_buf_read_u16(buf, &offset_t);
+
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
 	if (val != EC_PT_SZ || offset_t + val > offset_r)
 		goto err_inval;
 	ec_y = &buf->data[offset_t];
@@ -989,30 +1055,35 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 		goto err_inval;
 
 	/* creation data (skip) */
-	len = tpm_buf_read_u16(buf, &offset_r);
+	if (!tpm_buf_read_u16(buf, &offset_r, &len))
+		goto err;
 	offset_r += len;
 	if (offset_r > param_len)
 		goto err_inval;
 
 	/* creation digest (must be sha256) */
-	len = tpm_buf_read_u16(buf, &offset_r);
+	if (!tpm_buf_read_u16(buf, &offset_r, &len))
+		goto err;
 	offset_r += len;
 	if (len != SHA256_DIGEST_SIZE || offset_r > param_len)
 		goto err_inval;
 
 	/* TPMT_TK_CREATION follows */
 	/* tag, must be TPM_ST_CREATION (0x8021) */
-	val = tpm_buf_read_u16(buf, &offset_r);
+	if (!tpm_buf_read_u16(buf, &offset_r, &val))
+		goto err;
 	if (val != TPM2_ST_CREATION || offset_r > param_len)
 		goto err_inval;
 
 	/* hierarchy */
-	val = tpm_buf_read_u32(buf, &offset_r);
-	if (val != hierarchy || offset_r > param_len)
+	if (!tpm_buf_read_u32(buf, &offset_r, &val32))
+		goto err;
+	if (val32 != hierarchy || offset_r > param_len)
 		goto err_inval;
 
 	/* the ticket digest HMAC (might not be sha256) */
-	len = tpm_buf_read_u16(buf, &offset_r);
+	if (!tpm_buf_read_u16(buf, &offset_r, &len))
+		goto err;
 	offset_r += len;
 	if (offset_r > param_len)
 		goto err_inval;
@@ -1021,9 +1092,12 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 	 * finally we have the name, which is a sha256 digest plus a 2
 	 * byte algorithm type
 	 */
-	len = tpm_buf_read_u16(buf, &offset_r);
+	if (!tpm_buf_read_u16(buf, &offset_r, &len))
+		goto err;
 	if (offset_r + len != param_len + 8 || len != sizeof(resp_name))
 		goto err_inval;
+	if (offset_r + len > tpm_buf_length(buf))
+		goto err;
 
 	if (memcmp(resp_name, &buf->data[offset_r], sizeof(resp_name)) != 0) {
 		dev_err(&chip->dev, "primary key name comparison failed\n");
@@ -1049,8 +1123,10 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 	return 0;
 
 err_inval:
+	rc = -EINVAL;
+err:
 	tpm2_flush_context(chip, keyhandle);
-	return -EINVAL;
+	return rc;
 }
 
 /**
diff --git a/include/linux/tpm_buf.h b/include/linux/tpm_buf.h
index 28b92515db72..5192b8bed245 100644
--- a/include/linux/tpm_buf.h
+++ b/include/linux/tpm_buf.h
@@ -51,9 +51,10 @@ void tpm_buf_append(struct tpm_buf *buf, const u8 *new_data, u16 new_length);
 void tpm_buf_append_u8(struct tpm_buf *buf, const u8 value);
 void tpm_buf_append_u16(struct tpm_buf *buf, const u16 value);
 void tpm_buf_append_u32(struct tpm_buf *buf, const u32 value);
-u8 tpm_buf_read_u8(struct tpm_buf *buf, off_t *offset);
-u16 tpm_buf_read_u16(struct tpm_buf *buf, off_t *offset);
-u32 tpm_buf_read_u32(struct tpm_buf *buf, off_t *offset);
+bool __must_check tpm_buf_read_u16(const struct tpm_buf *buf, off_t *offset,
+				   u16 *value);
+bool __must_check tpm_buf_read_u32(const struct tpm_buf *buf, off_t *offset,
+				   u32 *value);
 void tpm_buf_append_handle(struct tpm_buf *buf, u32 handle);
 
 #endif
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index e996cd0b4273..edd10ea9052a 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -218,6 +218,7 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 	u16 parent_name_size = 0;
 	int blob_len = 0;
 	u32 flags;
+	u32 size;
 	int hash;
 	int rc;
 
@@ -288,18 +289,17 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 	if (rc)
 		goto out;
 
-	blob_len = tpm_buf_read_u32(buf, &offset);
-	if (buf->flags & TPM_BUF_INVALID) {
-		rc = -E2BIG;
+	if (!tpm_buf_read_u32(buf, &offset, &size)) {
+		rc = -EIO;
 		goto out;
 	}
 
-	if (buf->length - offset < blob_len) {
+	if (buf->length - offset < size) {
 		rc = -EFAULT;
 		goto out;
 	}
 
-	blob_len = tpm2_key_encode(payload, options, &buf->data[offset], blob_len);
+	blob_len = tpm2_key_encode(payload, options, &buf->data[offset], size);
 	if (blob_len < 0)
 		rc = blob_len;
 
-- 
2.47.3

