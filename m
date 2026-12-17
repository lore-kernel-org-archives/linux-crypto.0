Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551484;
	b=x8xepqUXLg01HdOYmxQn1A/yyct08uONn8ZduNZZvSAkXY/DRFWjD6kpe2BiXmAkPccz
	 dWbVPGM2y4WwWMEOEzdAnTwY5RnCnSRtHvNJxy+iMx/dudBJjgBEdvdeE/yrnghSMYzOZ
	 2ypEYLGKSUfMN1gJIv8l+RIxTQJAhMyHjROvsgkDhlKRxygnftz6DxXRFppe2KpE8Pxs5
	 Rl7Sytnm6KGqc8FnracdAMtjLkCWFK5a/3pULHT2bwCJYWSbZFsKTMhXEnxCDkKzdIXdY
	 uEJoUeu9qPoN7tz70qWHF+4etkBaPxFwauB9ugmCWEaGV9q4pTJEFvkQtgyXktljcmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551484;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TFR6THJI+nWplQ5UFsV4jgFjPta6pdwxETqYBO81po0=;
	b=fxwyQHSTAc3tEzxY6xgYs4KoolBrGNUkgFG1115Bhlk986ODOuEb+dRC6m+0XR4Ym7jD
	 B2uxGR+CTzA1ggn9emhRznwY5kzrV/Kz9dnYCVgEv3uhHj4QAmztPpUdH7YG6kfrodOxt
	 wGPHZNp2v08A0Hh3tIpVPPNnEcidqahuEbfExfcGil5kYwsI13o8ZMaiTieM3VadW2uGr
	 QVKfJqKus1XpfmHISfDchMfPe51P5eUwXxQuAOW7x4gzGlWpgNHbySQHnolBA7Z9xu0kx
	 7wWhszF6LzRNrqTfyOnZ7M3Eme+tinO7tB0CGa9NLkRelnmrhk5aIbReCf3IfGiOnSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CT+QPSv/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8AA50606A32D;
	Thu, 17 Dec 2026 23:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CT+QPSv/
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BBD601F000D9;
	Thu, 17 Dec 2026 23:51:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551484;
	bh=TFR6THJI+nWplQ5UFsV4jgFjPta6pdwxETqYBO81po0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CT+QPSv/NDL8KfClRzAISz+Z53sYlT1GFbZOLKcc3Yv5Hx2Tvj0lIdPa1W8JS9wAB
	 gkC8RnLJXNLcNMAOwyrUcW++q9OMcUTaDp0njTIzIcn0TWGmw4ppHj17ADC74qjiix
	 44Sw2vqHSPshONZGmYlHZ3p+DCZu02Fb5pk8s3290FzzzUQFp1whulx6O7rLTxEqW2
	 dX1wDKQR2S+QTsfr7hwoVSNWgrl/bAns9V8tZZfCiNZGEYFFFBwWmb3pNmkUWTrudA
	 80pJfsfPr/gmn7Fz9KpHod7NrurCdQ3QylOxYkKsxfYW4byR9y1x1tJZsjqsgXDtDf
	 AlzSauKiNzY6w==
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
Subject: [PATCH v5 02/38] tpm: Validate the primary before returning its handle
Date: Fri, 18 Dec 2026 01:50:30 +0200
Message-ID: <20261217235106.2732079-3-jarkko@kernel.org>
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

A malformed TPM2_CreatePrimary reply can leave a transient key loaded
and expose a partially parsed result to the caller.

Check the parameter and coordinate lengths and compare the returned
Name with the hash of the public area. Publish the handle and point only
on success. Flush the handle on failure.

Fixes: d2add27cf2b8 ("tpm: Add NULL primary creation")
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm2-sessions.c | 113 +++++++++++++++++--------------
 1 file changed, 61 insertions(+), 52 deletions(-)

diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 9608e545602c..0ac7386e7d42 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -1110,17 +1110,20 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 {
 	struct tpm_header *head = (struct tpm_header *)buf->data;
 	off_t offset_r = TPM_HEADER_SIZE, offset_t;
-	u16 len = TPM_HEADER_SIZE;
 	u32 total_len = be32_to_cpu(head->length);
+	u8 resp_name[TPM2_NULL_NAME_SIZE];
 	u32 val, param_len, keyhandle;
+	const u8 *ec_x, *ec_y;
+	u16 len;
 
+	if (tpm_buf_length(buf) < TPM_HEADER_SIZE + 4)
+		return -EIO;
 	keyhandle = tpm_buf_read_u32(buf, &offset_r);
-	if (handle)
-		*handle = keyhandle;
-	else
-		tpm2_flush_context(chip, keyhandle);
-
+	if (total_len < TPM_HEADER_SIZE + 8 || total_len > tpm_buf_length(buf))
+		goto err_inval;
 	param_len = tpm_buf_read_u32(buf, &offset_r);
+	if (param_len > total_len - TPM_HEADER_SIZE - 8)
+		goto err_inval;
 	/*
 	 * param_len doesn't include the header, but all the other
 	 * lengths and offsets do, so add it to parm len to make
@@ -1128,140 +1131,146 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 	 */
 	param_len += TPM_HEADER_SIZE;
 
-	if (param_len + 8 > total_len)
-		return -EINVAL;
 	len = tpm_buf_read_u16(buf, &offset_r);
 	offset_t = offset_r;
-	if (offset_r + len > tpm_buf_length(buf))
-		return -EINVAL;
-	if (name) {
-		/*
-		 * now we have the public area, compute the name of
-		 * the object
-		 */
-		put_unaligned_be16(TPM_ALG_SHA256, name);
-		sha256(&buf->data[offset_r], len, name + 2);
-	}
+	offset_r += len;
+	if (offset_r > param_len || offset_r > tpm_buf_length(buf))
+		goto err_inval;
+
+	put_unaligned_be16(TPM_ALG_SHA256, resp_name);
+	sha256(&buf->data[offset_t], len, resp_name + 2);
 
 	/* validate the public key */
 	val = tpm_buf_read_u16(buf, &offset_t);
 
 	/* key type (must be what we asked for) */
 	if (val != TPM_ALG_ECC)
-		return -EINVAL;
+		goto err_inval;
 	val = tpm_buf_read_u16(buf, &offset_t);
 
 	/* name algorithm */
 	if (val != TPM_ALG_SHA256)
-		return -EINVAL;
+		goto err_inval;
 	val = tpm_buf_read_u32(buf, &offset_t);
 
 	/* object properties */
 	if (val != TPM2_OA_NULL_KEY)
-		return -EINVAL;
+		goto err_inval;
 
 	/* auth policy (empty) */
 	val = tpm_buf_read_u16(buf, &offset_t);
 	if (val != 0)
-		return -EINVAL;
+		goto err_inval;
 
 	/* symmetric key parameters */
 	val = tpm_buf_read_u16(buf, &offset_t);
 	if (val != TPM_ALG_AES)
-		return -EINVAL;
+		goto err_inval;
 
 	/* symmetric key length */
 	val = tpm_buf_read_u16(buf, &offset_t);
 	if (val != AES_KEY_BITS)
-		return -EINVAL;
+		goto err_inval;
 
 	/* symmetric encryption scheme */
 	val = tpm_buf_read_u16(buf, &offset_t);
 	if (val != TPM_ALG_CFB)
-		return -EINVAL;
+		goto err_inval;
 
 	/* signing scheme */
 	val = tpm_buf_read_u16(buf, &offset_t);
 	if (val != TPM_ALG_NULL)
-		return -EINVAL;
+		goto err_inval;
 
 	/* ECC Curve */
 	val = tpm_buf_read_u16(buf, &offset_t);
 	if (val != TPM2_ECC_NIST_P256)
-		return -EINVAL;
+		goto err_inval;
 
 	/* KDF Scheme */
 	val = tpm_buf_read_u16(buf, &offset_t);
 	if (val != TPM_ALG_NULL)
-		return -EINVAL;
+		goto err_inval;
 
 	/* extract public key (x and y points) */
 	val = tpm_buf_read_u16(buf, &offset_t);
-	if (val != EC_PT_SZ)
-		return -EINVAL;
-	memcpy(chip->null_ec_key_x, &buf->data[offset_t], val);
+	if (val != EC_PT_SZ || offset_t + val > offset_r)
+		goto err_inval;
+	ec_x = &buf->data[offset_t];
 	offset_t += val;
 	val = tpm_buf_read_u16(buf, &offset_t);
-	if (val != EC_PT_SZ)
-		return -EINVAL;
-	memcpy(chip->null_ec_key_y, &buf->data[offset_t], val);
+	if (val != EC_PT_SZ || offset_t + val > offset_r)
+		goto err_inval;
+	ec_y = &buf->data[offset_t];
 	offset_t += val;
 
-	/* original length of the whole TPM2B */
-	offset_r += len;
-
 	/* should have exactly consumed the TPM2B public structure */
 	if (offset_t != offset_r)
-		return -EINVAL;
-	if (offset_r > param_len)
-		return -EINVAL;
+		goto err_inval;
 
 	/* creation data (skip) */
 	len = tpm_buf_read_u16(buf, &offset_r);
 	offset_r += len;
 	if (offset_r > param_len)
-		return -EINVAL;
+		goto err_inval;
 
 	/* creation digest (must be sha256) */
 	len = tpm_buf_read_u16(buf, &offset_r);
 	offset_r += len;
 	if (len != SHA256_DIGEST_SIZE || offset_r > param_len)
-		return -EINVAL;
+		goto err_inval;
 
 	/* TPMT_TK_CREATION follows */
 	/* tag, must be TPM_ST_CREATION (0x8021) */
 	val = tpm_buf_read_u16(buf, &offset_r);
 	if (val != TPM2_ST_CREATION || offset_r > param_len)
-		return -EINVAL;
+		goto err_inval;
 
 	/* hierarchy */
 	val = tpm_buf_read_u32(buf, &offset_r);
 	if (val != hierarchy || offset_r > param_len)
-		return -EINVAL;
+		goto err_inval;
 
 	/* the ticket digest HMAC (might not be sha256) */
 	len = tpm_buf_read_u16(buf, &offset_r);
 	offset_r += len;
 	if (offset_r > param_len)
-		return -EINVAL;
+		goto err_inval;
 
 	/*
 	 * finally we have the name, which is a sha256 digest plus a 2
 	 * byte algorithm type
 	 */
 	len = tpm_buf_read_u16(buf, &offset_r);
-	if (offset_r + len != param_len + 8)
-		return -EINVAL;
-	if (len != SHA256_DIGEST_SIZE + 2)
-		return -EINVAL;
+	if (offset_r + len != param_len + 8 || len != sizeof(resp_name))
+		goto err_inval;
 
-	if (memcmp(chip->null_key_name, &buf->data[offset_r],
-		   SHA256_DIGEST_SIZE + 2) != 0) {
+	if (memcmp(resp_name, &buf->data[offset_r], sizeof(resp_name)) != 0) {
+		dev_err(&chip->dev, "primary key name comparison failed\n");
+		goto err_inval;
+	}
+
+	if (name == chip->null_key_name) {
+		memcpy(chip->null_ec_key_x, ec_x, EC_PT_SZ);
+		memcpy(chip->null_ec_key_y, ec_y, EC_PT_SZ);
+	} else if (memcmp(chip->null_key_name, resp_name, sizeof(resp_name)) != 0) {
 		dev_err(&chip->dev, "NULL Seed name comparison failed\n");
-		return -EINVAL;
+		goto err_inval;
 	}
 
+	if (name)
+		memcpy(name, resp_name, sizeof(resp_name));
+
+	if (handle)
+		*handle = keyhandle;
+	else
+		tpm2_flush_context(chip, keyhandle);
+
 	return 0;
+
+err_inval:
+	tpm2_flush_context(chip, keyhandle);
+	return -EINVAL;
 }
 
 /**
-- 
2.47.3

