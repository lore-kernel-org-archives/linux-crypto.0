Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466136;
	b=bZDs0IweB++0mbJSHNy8tIMruZEb17e0/J+5Nv/djPKo1H6JP+16IA0tp2hiNYD5S31l
	 E+5z6wy65+SA0bwkEIXYNTyhImGC/32RTkniIFNnsQZeARKcJyVD430sDxXAKLIanjqTo
	 rohSOupqHUZ33DSIWPxSt45lNB5MTixc9V//z5h98q8RkajlKva+gUKo4okwx+vrFgxNC
	 TpqqvtBEHeSowuRl8YjK9t2T8lQ3vZDPYUkRRqtFJaIgGJs6F4wYTLwSxfR7gmMGUryT3
	 AGGwJQfjJW40noBn19Ktksd69DTCKX5sDYr+xikOrPvGIu3IViUhgz2yzcleqBbOSJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466136;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WZ3v5IrdKA0i+udfe4Fqs/TDDdyw78kSD2I6AioqAHw=;
	b=5ExT7BwuQ8J0wIRcRgBbAsh9zt0ifiGlNoqhjeSnGKQ5O12FaRrV2l/BE24qYOZuuhSP
	 5zYILUfAzTQgUejd0PyCkFTYSoOZoLgoC3VRPl8vcP4TYFpFeZi3nJCAktX4sq/EiU/j4
	 XiVe7TbZeqEWqUiRLkJxffS7op726pljd6Qjg/rSv/M3Gu1gv+DE4z1ncLK4CB6mG6EAo
	 uKp2A7xEt1kj5uRegbYihIHbl6BTWW8E57i8mAcFAu1+Qx2G1PZ9pCGePaEjf7xB5uqPg
	 0p/kT1VicrLsfMPYO4y6ji3OaeX0AmW0DC00NmIE4GQu/lnA6Hv4d4xAuA/TGFkcYPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nasPZ+f3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 73582606A324;
	Thu, 17 Dec 2026 00:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nasPZ+f3
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9C2EF1F01565;
	Thu, 17 Dec 2026 00:08:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466136;
	bh=WZ3v5IrdKA0i+udfe4Fqs/TDDdyw78kSD2I6AioqAHw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nasPZ+f340j01xfY9NKdUglL0K+EWAJyNWwndAt3jQzXTorUY3lzbQdBA/n576vGg
	 QivNesFkgcduiKjv0Y9MEHdnr+k6u9Vtbiuf6J6AaruwEJ97TknYaPsDc7iPbVYlQk
	 n0eUcaHCZIHK+veiKbkTlxzDQ8fyd3C+W33Xz45D9gUXihaKDS1jEsoUu0INvg2JUA
	 HjqAvJQtYcL/Bx9rGICIit+T0Wi4hv/E2mpgV0GiOCknDY215aeDHOSkwelPlNjFgT
	 tZb2vQjmXpQk8mbkHidoTmviXotsH/Gwn+hZMkTGsj6eiVkgcO15MEnpcdY9i0gw+F
	 o+4NJSvPd+DqA==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	Jarkko Sakkinen <jarkko@kernel.org>,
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
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	sigma star Kernel Team <upstream+dcp@sigma-star.at>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: [PATCH v4 12/37] tpm-buf: Make tpm_buf_read*() fallible
Date: Thu, 17 Dec 2026 02:07:37 +0200
Message-ID: <20261217000802.3450604-13-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217000802.3450604-1-jarkko@kernel.org>
References: <20261217000802.3450604-1-jarkko@kernel.org>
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

A short read returns zero, which is also a valid field value. Return false
on truncation instead of warning and setting TPM_BUF_INVALID. Write the
value and advance the offset only on success. Keep the bounds check and the
HMAC-only byte reader private to the driver.

Limit response decryption to the parameter area, excluding the trailing
session. Check lengths in tpm2_parse_create_primary() and return -EIO for a
truncated TPM2_Create response in tpm2_seal_trusted().

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm-buf.c                |  70 +++------
 drivers/char/tpm/tpm.h                    |  28 ++++
 drivers/char/tpm/tpm2-cmd.c               |  16 +-
 drivers/char/tpm/tpm2-sessions.c          | 172 ++++++++++++++++------
 include/linux/tpm_buf.h                   |   5 +-
 security/keys/trusted-keys/trusted_tpm2.c |  10 +-
 6 files changed, 188 insertions(+), 113 deletions(-)

diff --git a/drivers/char/tpm/tpm-buf.c b/drivers/char/tpm/tpm-buf.c
index 29d7e554b178..76d62a5d13ce 100644
--- a/drivers/char/tpm/tpm-buf.c
+++ b/drivers/char/tpm/tpm-buf.c
@@ -186,62 +186,24 @@ void tpm_buf_append_handle(struct tpm_buf *buf, u32 handle)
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
+bool tpm_buf_read_u16(struct tpm_buf *buf, off_t *offset, u16 *value)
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
 
@@ -249,16 +211,20 @@ EXPORT_SYMBOL_GPL(tpm_buf_read_u16);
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
+bool tpm_buf_read_u32(struct tpm_buf *buf, off_t *offset, u32 *value)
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
index 5b0e61e8b2ff..4342db038960 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -72,6 +72,34 @@ static inline void tpm_buf_append_empty_auth(struct tpm_buf *buf, u32 handle)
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
+static inline bool tpm_buf_read(struct tpm_buf *buf, off_t *offset, size_t count, void *output)
+{
+	off_t next_offset;
+
+	next_offset = *offset + count;
+	if (next_offset > buf->length)
+		return false;
+
+	memcpy(output, &buf->data[*offset], count);
+	*offset = next_offset;
+	return true;
+}
+
+static inline bool tpm_buf_read_u8(struct tpm_buf *buf, off_t *offset, u8 *value)
+{
+	return tpm_buf_read(buf, offset, sizeof(*value), value);
+}
+
 int tpm1_pm_suspend(struct tpm_chip *chip, u32 tpm_suspend_pcr);
 int tpm1_auto_startup(struct tpm_chip *chip);
 int tpm1_do_selftest(struct tpm_chip *chip);
diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index 7f583acb75ed..47be05155297 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -731,6 +731,7 @@ int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 	u32 mso = tpm2_handle_mso(handle);
 	off_t offset = TPM_HEADER_SIZE;
 	int rc, name_size_alg;
+	u16 size;
 
 	if (mso != TPM2_MSO_PERSISTENT && mso != TPM2_MSO_VOLATILE &&
 	    mso != TPM2_MSO_NVRAM) {
@@ -746,7 +747,10 @@ int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 		return tpm_ret_to_err(rc);
 
 	/* Skip TPMT_PUBLIC: */
-	offset += tpm_buf_read_u16(buf, &offset);
+	if (!tpm_buf_read_u16(buf, &offset, &size))
+		return -EIO;
+
+	offset += size;
 
 	/*
 	 * Ensure space for the length field of TPM2B_NAME and hashAlg field of
@@ -755,18 +759,20 @@ int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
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
index 8d6d263c8e1d..554fbce88bf5 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -513,21 +513,41 @@ static int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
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
@@ -561,7 +581,11 @@ static int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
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
@@ -613,7 +637,10 @@ static int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *bu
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
@@ -627,26 +654,39 @@ static int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *bu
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
@@ -687,8 +727,9 @@ static int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *bu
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
@@ -802,7 +843,7 @@ static int tpm2_parse_start_auth_session(struct tpm2_auth *auth,
 	struct tpm_header *head = (struct tpm_header *)buf->data;
 	u32 tot_len = be32_to_cpu(head->length);
 	off_t offset = TPM_HEADER_SIZE;
-	u32 val;
+	u16 val;
 
 	/* we're starting after the header so adjust the length */
 	tot_len -= TPM_HEADER_SIZE;
@@ -811,8 +852,12 @@ static int tpm2_parse_start_auth_session(struct tpm2_auth *auth,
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
@@ -977,18 +1022,20 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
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
@@ -996,74 +1043,93 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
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
@@ -1074,30 +1140,35 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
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
@@ -1106,9 +1177,12 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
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
@@ -1134,8 +1208,10 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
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
index 28b92515db72..b5e5022d24f8 100644
--- a/include/linux/tpm_buf.h
+++ b/include/linux/tpm_buf.h
@@ -51,9 +51,8 @@ void tpm_buf_append(struct tpm_buf *buf, const u8 *new_data, u16 new_length);
 void tpm_buf_append_u8(struct tpm_buf *buf, const u8 value);
 void tpm_buf_append_u16(struct tpm_buf *buf, const u16 value);
 void tpm_buf_append_u32(struct tpm_buf *buf, const u32 value);
-u8 tpm_buf_read_u8(struct tpm_buf *buf, off_t *offset);
-u16 tpm_buf_read_u16(struct tpm_buf *buf, off_t *offset);
-u32 tpm_buf_read_u32(struct tpm_buf *buf, off_t *offset);
+bool tpm_buf_read_u16(struct tpm_buf *buf, off_t *offset, u16 *value);
+bool tpm_buf_read_u32(struct tpm_buf *buf, off_t *offset, u32 *value);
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

