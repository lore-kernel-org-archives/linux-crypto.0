Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729067;
	b=X1+18L3M8FjwXWnDxJTPX3Ij2fFSkIHHYUBSRZJhALqrj7jsH75E+jrrYduwxQw8ApqB
	 5vQsGIZjBMNQBeG8pBmudtiaDvL2DzZ7bjp9A68oNJeVBq2FrA2pQkjvdLztRFkI8n0IH
	 PHdGg2GnumqnPScvuztBlf1E0Rs/yXdW6R1pTp2pmUUK+Mq2S27im3CCcIWqpujoGSGyC
	 6bXx0dybcM64klspqtqOaRwDjH0D3BZ3FrS3VQT8IL9m9Sd5okfr2lyR/61/ikSF9am6t
	 572RaCQ/6weqWphOYfihgtsNTCti1m061QrVbZqoub0x7QCB1DWTyUPvPARUR2kDObA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729067;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TFR6THJI+nWplQ5UFsV4jgFjPta6pdwxETqYBO81po0=;
	b=kmMY4uYaZAhvViu4XWQopnu9wk8Hcdm58eIzPAhs6Sp2GtMMc7JbY45qStIbPz0xeW7e
	 7vcneYKgr4C3F0Co3YrFEnn9mpjpl/or8H6JapDyEisfgRqZju3uT1gJszPqhUJiYDDcF
	 Klw4D5Cs/iAjCttlQ5Gu4nnnImy1VbEiMP3cepm8xdq8xLLMzpcGkTzqImk+rfvuvM1u4
	 FSJoZFmI9RrDl8t4qaC6foCcXeCqs3aDX759fLy77RsKgglxgndk7LizpnUI9l0DhuqiV
	 tBR+SLIiBFKSNPFHzJq0sFmGvJf9uI2gqcmskqT0oonmQ7XThMO8rWfYvRZjj7KSojw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWX0F4zR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DFEF1606A332;
	Sun, 20 Dec 2026 01:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWX0F4zR
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id F22271F000DC;
	Sun, 20 Dec 2026 01:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729066;
	bh=TFR6THJI+nWplQ5UFsV4jgFjPta6pdwxETqYBO81po0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HWX0F4zR/D6tFIlaS1J3VqsZ2DzvI6WG613/QagWceoyWuheMfvFvQAhHzdlHjLss
	 nP5oYoHTS2ge4SWhnX234sgjKdGAaLlierFQ5tOzVBONFljotNR+LMhgtJOSHOToHD
	 I6tXrYyeP1huDaRoEbwMAJep4yzvanYFZmswabdzzur+U65TNJvrE47jFvjUPkhtls
	 6jee1PnMImaT+MWKvwDmoKo6nUhoizWHNpOpVaPrEzeOY8uONBAKaJ1jUzS7tNSxqu
	 z0pLfXpEEvKSwM061xiKjWYsMwHB+P8qKgy6j8YUEFGogTmbF0DIGidQghdmfcj8VB
	 JvHYnr+iK5T9g==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kees Cook <kees@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH 05/25] tpm: Validate the primary before returning its handle
Date: Sun, 20 Dec 2026 03:10:16 +0200
Message-ID: <20261220011037.1461168-6-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220011037.1461168-1-jarkko@kernel.org>
References: <20261220011037.1461168-1-jarkko@kernel.org>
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

