Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551568;
	b=QdptGoDgFeWpiKit8q1FsmqpSKRDbaNRJUg3dvVhWgZIGHTBBRHY0kkEy073VkQjxuw8
	 G+dA4OQeaRwWSheodm7uMa6Sa0BdeU+s3bmEcKo+qUKhRhc7u+aoOfHuLXdKp3PyVADtx
	 iPIeknXgtHuuOqopS5NkFXpZaGFRqMs8UPkc2r8duPF08enwtpc4ca0WDHFNIyE7inHBO
	 pP+np/f9vYimEDx6Utqzj9OHnBej0B38/f2x5HZzDzFApPk9ySoBchwb0ZEG+/9CHywn/
	 Qv6Rso+Oi7/QEfrog9LW6gVOIGTrTpSMef0EEMCFtvU5mjjfrBxAPhxU3/KniPVRuWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551568;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XsRhSaStKU0hIa/f7JNqbbHDGYCPBQ253AclDwrpeHk=;
	b=BeTOsWDOHquGiYqjUIqLEIw1R8hk1Zenak3ipTxzgz4bqI6+hrsVAQHnJiA7YIkSqsIb
	 NTPRZiutBxd1qtiSmspMg9kYa+97ilrauGiOANplYWMB/cviwd7cmy62+mATxnuqPF9vC
	 HErTqiiL9tlgWIh2PyvfYwXC//P6cw+IsXBdDQMVUSa/PBBNojV2qMxvUKsyT1DDYm5BP
	 tVDrz8FgtQzDAImDscyF9Xjz64S16x5kN9YG44ZnEl7g/wmuhINVIXywZg6ZvgiYsr2PX
	 zxgBW0ZIrtXeXdRRdmWvH+ON/a8D8zkPqfxLWYlDgh1fG+n7y+zvUa7CW6sEkfsg9aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jDV5GiFh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8AD30606A329;
	Thu, 17 Dec 2026 23:52:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jDV5GiFh
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 62F5F1F000DC;
	Thu, 17 Dec 2026 23:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551568;
	bh=XsRhSaStKU0hIa/f7JNqbbHDGYCPBQ253AclDwrpeHk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jDV5GiFh8LE7/B2nfahv1Cj7d1mzVZUQieEfteZd/c7a3ywk6ldBNCVGhseoY0qFJ
	 5pL6jYL7pGvJ2pRJVtQwX5ljMQKlt6ixHX6aP+Sfb2q/NMZmQ1NtAuPS8NwU8n3nLe
	 g3q3HOeJtdH/7lis4VI+3JxT5/QKFAT5xbP4Q1fVFmBOXdru9aS2BakWK/rQ/k6lIN
	 Nug4NXTqeEVpTWVDvlPaYlYkYb1/uxI63ioMJ1BlcmEs3MygbHsP73stUWYFaBgSW/
	 ZfFsq8bTSs+yVZs3nzB4h/BTgYqitsTaFUJbG5zJA/S3TgvNs0LV8gKvrQKoNDEbe5
	 A3NZrJFLiTXOA==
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
Subject: [PATCH v5 24/38] tpm2-sessions: Use the session hash for command and response HMACs
Date: Fri, 18 Dec 2026 01:50:52 +0200
Message-ID: <20261217235106.2732079-25-jarkko@kernel.org>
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

From: James Bottomley <James.Bottomley@HansenPartnership.com>

The command and response paths assume SHA-256 and fixed-size nonces.
Policy sessions need the name algorithm of the authorized object.

Use the TCG hash and HMAC helpers and size the nonces and session
value according to the session digest. Keep SHA-256 for ordinary HMAC
sessions and for KDFe, which follows the salting key's name algorithm.

Link: https://lore.kernel.org/r/405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com
Signed-off-by: James Bottomley <James.Bottomley@HansenPartnership.com>
Co-developed-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm2-cmd.c      |  24 ++---
 drivers/char/tpm/tpm2-sessions.c | 169 +++++++++++++------------------
 2 files changed, 78 insertions(+), 115 deletions(-)

diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index c844dd7e1506..371e7594c58c 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -18,6 +18,7 @@
 #include "tpm.h"
 #include <crypto/hash_info.h>
 #include <crypto/sha2.h>
+#include <linux/tcg_hash.h>
 #include <linux/unaligned.h>
 
 static bool disable_pcr_integrity;
@@ -670,26 +671,15 @@ int tpm2_find_cc(struct tpm_chip *chip, u32 cc)
 	return -1;
 }
 
-/*
- * Name Size based on TPM algorithm (assumes no hash bigger than 255)
- */
 static int name_size(const u8 *name)
 {
-	u16 hash_alg = get_unaligned_be16(name);
-
-	switch (hash_alg) {
-	case TCG_ALG_SHA1:
-		return SHA1_DIGEST_SIZE + 2;
-	case TCG_ALG_SHA256:
-		return SHA256_DIGEST_SIZE + 2;
-	case TCG_ALG_SHA384:
-		return SHA384_DIGEST_SIZE + 2;
-	case TCG_ALG_SHA512:
-		return SHA512_DIGEST_SIZE + 2;
-	default:
-		pr_warn("tpm: unsupported name algorithm: 0x%04x\n", hash_alg);
+	u16 alg = get_unaligned_be16(name);
+	unsigned int size;
+
+	size = tcg_hash_digestsize(alg);
+	if (!size)
 		return -EINVAL;
-	}
+	return sizeof(alg) + size;
 }
 
 /**
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index e36d830bc0cb..39ebdd5f024f 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -68,24 +68,11 @@ struct tpm2_auth {
 	u32 session;
 	u16 hash_alg;
 	u16 digest_size;
-	/*
-	 * the size here is variable and set by the size of our_nonce
-	 * which must be between 16 and the name hash length. we set
-	 * the maximum sha256 size for the greatest protection
-	 */
-	u8 our_nonce[SHA256_DIGEST_SIZE];
-	u8 tpm_nonce[SHA256_DIGEST_SIZE];
-	/*
-	 * The session key uses SHA-256. The passphrase can be as long
-	 * as the name digest of the object being authorized.
-	 *
-	 * Note: these fields must be adjacent and in this order
-	 * because several HMAC/KDF schemes use the combination of the
-	 * session_key and passphrase.
-	 */
-	u8 session_key[SHA256_DIGEST_SIZE];
-	u8 passphrase[TPM2_MAX_DIGEST_SIZE];
-	int passphrase_len;
+	u8 our_nonce[TPM2_MAX_DIGEST_SIZE];
+	u8 tpm_nonce[TPM2_MAX_DIGEST_SIZE];
+	/* sessionValue = sessionKey (empty if unsalted) || authValue */
+	u8 session_value[2 * TPM2_MAX_DIGEST_SIZE];
+	u16 session_value_len;
 	/* saved session attributes: */
 	u8 attrs;
 	bool has_rhandle;
@@ -203,8 +190,8 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, u8 attributes,
 				 const u8 *passphrase, int passphrase_len)
 {
 	struct tpm_buf *buf = tpm_chip_buf(chip);
-	u8 nonce[SHA256_DIGEST_SIZE];
 	struct tpm2_auth *auth;
+	u16 key_len;
 	u32 len;
 
 	if (!IS_ENABLED(CONFIG_TCG_TPM2_HMAC) && !tpm2_chip_auth(chip)) {
@@ -228,9 +215,14 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, u8 attributes,
 		passphrase_len--;
 
 	auth->attrs = attributes;
-	auth->passphrase_len = passphrase_len;
+	key_len = auth->salted ? auth->digest_size : 0;
+	if (WARN_ON_ONCE((unsigned int)passphrase_len > TPM2_MAX_DIGEST_SIZE)) {
+		buf->flags |= TPM_BUF_INVALID;
+		return;
+	}
+	auth->session_value_len = key_len + passphrase_len;
 	if (passphrase_len)
-		memcpy(auth->passphrase, passphrase, passphrase_len);
+		memcpy(auth->session_value + key_len, passphrase, passphrase_len);
 
 	if (auth->session != tpm_buf_length(buf)) {
 		/* we're not the first session */
@@ -242,23 +234,20 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, u8 attributes,
 		}
 
 		/* add our new session */
-		len += 9 + 2 * SHA256_DIGEST_SIZE;
+		len += 9 + 2 * auth->digest_size;
 		put_unaligned_be32(len, &buf->data[auth->session]);
 	} else {
-		tpm_buf_append_u32(buf, 9 + 2 * SHA256_DIGEST_SIZE);
+		tpm_buf_append_u32(buf, 9 + 2 * auth->digest_size);
 	}
 
-	/* random number for our nonce */
-	get_random_bytes(nonce, sizeof(nonce));
-	memcpy(auth->our_nonce, nonce, sizeof(nonce));
+	get_random_bytes(auth->our_nonce, auth->digest_size);
 	tpm_buf_append_u32(buf, auth->handle);
-	/* our new nonce */
-	tpm_buf_append_u16(buf, SHA256_DIGEST_SIZE);
-	tpm_buf_append(buf, nonce, SHA256_DIGEST_SIZE);
+	tpm_buf_append_u16(buf, auth->digest_size);
+	tpm_buf_append(buf, auth->our_nonce, auth->digest_size);
 	tpm_buf_append_u8(buf, auth->attrs);
-	/* and put a placeholder for the hmac */
-	tpm_buf_append_u16(buf, SHA256_DIGEST_SIZE);
-	tpm_buf_append(buf, nonce, SHA256_DIGEST_SIZE);
+	/* Reserve space for the HMAC. */
+	tpm_buf_append_u16(buf, auth->digest_size);
+	tpm_buf_append(buf, auth->our_nonce, auth->digest_size);
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_hmac_session);
 
@@ -293,6 +282,13 @@ static void tpm2_kdfa(const struct tpm2_auth *auth, const u8 *key, u32 key_len,
 	memzero_explicit(block, sizeof(block));
 }
 
+static void tpm2_derive_cfb_key_iv(struct tpm2_auth *auth, const u8 *newer,
+				   const u8 *older)
+{
+	tpm2_kdfa(auth, auth->session_value, auth->session_value_len, "CFB",
+		  newer, older, sizeof(auth->scratch), auth->scratch);
+}
+
 /*
  * Somewhat of a bastardization of the real KDFe.  We're assuming
  * we're working with known point sizes for the input parameters and
@@ -421,13 +417,18 @@ static int tpm_buf_append_salt(struct tpm_buf *buf, struct tpm_chip *chip,
 }
 #endif /* CONFIG_TCG_TPM2_HMAC */
 
-static void tpm2_auth_hmac_init(struct hmac_sha256_ctx *hctx, const struct tpm2_auth *auth)
+static void tpm2_auth_hmac(const struct tpm2_auth *auth, const u8 *hash,
+			   const u8 *newer, const u8 *older, u8 *out)
 {
-	if (auth->salted)
-		hmac_sha256_init_usingrawkey(hctx, auth->session_key,
-					     sizeof(auth->session_key) + auth->passphrase_len);
-	else
-		hmac_sha256_init_usingrawkey(hctx, auth->passphrase, auth->passphrase_len);
+	u16 alg = auth->hash_alg;
+	union tcg_hmac_ctx hctx;
+
+	tcg_hmac_init(alg, &hctx, auth->session_value, auth->session_value_len);
+	tcg_hmac_update(alg, &hctx, hash, auth->digest_size);
+	tcg_hmac_update(alg, &hctx, newer, auth->digest_size);
+	tcg_hmac_update(alg, &hctx, older, auth->digest_size);
+	tcg_hmac_update(alg, &hctx, &auth->attrs, 1);
+	tcg_hmac_final(alg, &hctx, out);
 }
 
 /**
@@ -448,17 +449,16 @@ static void tpm2_auth_hmac_init(struct hmac_sha256_ctx *hctx, const struct tpm2_
  */
 int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 {
-	u32 cc, handles, val;
-	struct tpm2_auth *auth = chip->auth;
-	int i;
 	struct tpm_header *head = (struct tpm_header *)buf->data;
 	off_t offset_s = TPM_HEADER_SIZE, offset_p;
+	struct tpm2_auth *auth = chip->auth;
+	u8 cphash[TPM2_MAX_DIGEST_SIZE];
+	union tcg_hash_ctx sctx;
+	u32 cc, handles, val;
 	u8 *hmac = NULL;
 	u32 attrs;
-	u8 cphash[SHA256_DIGEST_SIZE];
-	struct sha256_ctx sctx;
-	struct hmac_sha256_ctx hctx;
 	int ret;
+	int i;
 
 	if (!auth)
 		return -EIO;
@@ -547,10 +547,7 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	if (auth->attrs & TPM2_SA_DECRYPT) {
 		u16 len;
 
-		/* need key and IV */
-		tpm2_kdfa(auth, auth->session_key, SHA256_DIGEST_SIZE + auth->passphrase_len,
-			  "CFB", auth->our_nonce, auth->tpm_nonce,
-			  AES_KEY_BYTES + AES_BLOCK_SIZE, auth->scratch);
+		tpm2_derive_cfb_key_iv(auth, auth->our_nonce, auth->tpm_nonce);
 
 		if (!tpm_buf_read_u16(buf, &offset_p, &len)) {
 			ret = -EIO;
@@ -566,24 +563,15 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	}
 #endif
 
-	sha256_init(&sctx);
-	/* ordinal is already BE */
-	sha256_update(&sctx, (u8 *)&head->ordinal, sizeof(head->ordinal));
-	/* add the handle names */
+	tcg_hash_init(auth->hash_alg, &sctx);
+	tcg_hash_update(auth->hash_alg, &sctx, &head->ordinal, sizeof(head->ordinal));
 	for (i = 0; i < handles; i++)
-		sha256_update(&sctx, auth->name[i], auth->name_size_tbl[i]);
+		tcg_hash_update(auth->hash_alg, &sctx, auth->name[i], auth->name_size_tbl[i]);
 	if (offset_s != tpm_buf_length(buf))
-		sha256_update(&sctx, &buf->data[offset_s],
-			      tpm_buf_length(buf) - offset_s);
-	sha256_final(&sctx, cphash);
-
-	/* now calculate the hmac */
-	tpm2_auth_hmac_init(&hctx, auth);
-	hmac_sha256_update(&hctx, cphash, sizeof(cphash));
-	hmac_sha256_update(&hctx, auth->our_nonce, sizeof(auth->our_nonce));
-	hmac_sha256_update(&hctx, auth->tpm_nonce, sizeof(auth->tpm_nonce));
-	hmac_sha256_update(&hctx, &auth->attrs, 1);
-	hmac_sha256_final(&hctx, hmac);
+		tcg_hash_update(auth->hash_alg, &sctx, &buf->data[offset_s],
+				tpm_buf_length(buf) - offset_s);
+	tcg_hash_final(auth->hash_alg, &sctx, cphash);
+	tpm2_auth_hmac(auth, cphash, auth->our_nonce, auth->tpm_nonce, hmac);
 	return 0;
 
 err:
@@ -605,10 +593,9 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 	struct tpm_header *head = (struct tpm_header *)buf->data;
 	struct tpm2_auth *auth = chip->auth;
 	u16 tag = be16_to_cpu(head->tag);
-	u8 rphash[SHA256_DIGEST_SIZE];
-	struct hmac_sha256_ctx hctx;
+	u8 rphash[TPM2_MAX_DIGEST_SIZE];
 	off_t offset_s, offset_p;
-	struct sha256_ctx sctx;
+	union tcg_hash_ctx sctx;
 	u8 session_attrs;
 	u32 parm_len;
 	u16 len;
@@ -649,7 +636,7 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 
 	if (offset_s + len > tpm_buf_length(buf))
 		goto out;
-	if (len != SHA256_DIGEST_SIZE)
+	if (len != auth->digest_size)
 		goto out;
 	memcpy(auth->tpm_nonce, &buf->data[offset_s], len);
 	offset_s += len;
@@ -662,30 +649,19 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 
 	if (offset_s + len != tpm_buf_length(buf))
 		goto out;
-	if (len != SHA256_DIGEST_SIZE)
+	if (len != auth->digest_size)
 		goto out;
 	/*
 	 * offset_s points to the HMAC. now calculate comparison, beginning
 	 * with rphash
 	 */
-	sha256_init(&sctx);
-	/* yes, I know this is now zero, but it's what the standard says */
-	sha256_update(&sctx, (u8 *)&head->return_code,
-		      sizeof(head->return_code));
-	/* ordinal is already BE */
-	sha256_update(&sctx, (u8 *)&auth->ordinal, sizeof(auth->ordinal));
-	sha256_update(&sctx, &buf->data[offset_p], parm_len);
-	sha256_final(&sctx, rphash);
-
-	/* now calculate the hmac */
-	tpm2_auth_hmac_init(&hctx, auth);
-	hmac_sha256_update(&hctx, rphash, sizeof(rphash));
-	hmac_sha256_update(&hctx, auth->tpm_nonce, sizeof(auth->tpm_nonce));
-	hmac_sha256_update(&hctx, auth->our_nonce, sizeof(auth->our_nonce));
-	hmac_sha256_update(&hctx, &auth->attrs, 1);
-	/* we're done with the rphash, so put our idea of the hmac there */
-	hmac_sha256_final(&hctx, rphash);
-	if (crypto_memneq(rphash, &buf->data[offset_s], SHA256_DIGEST_SIZE)) {
+	tcg_hash_init(auth->hash_alg, &sctx);
+	tcg_hash_update(auth->hash_alg, &sctx, &head->return_code, sizeof(head->return_code));
+	tcg_hash_update(auth->hash_alg, &sctx, &auth->ordinal, sizeof(auth->ordinal));
+	tcg_hash_update(auth->hash_alg, &sctx, &buf->data[offset_p], parm_len);
+	tcg_hash_final(auth->hash_alg, &sctx, rphash);
+	tpm2_auth_hmac(auth, rphash, auth->tpm_nonce, auth->our_nonce, rphash);
+	if (crypto_memneq(rphash, &buf->data[offset_s], auth->digest_size)) {
 		dev_err(&chip->dev, "TPM: HMAC check failed\n");
 		goto out;
 	}
@@ -694,10 +670,7 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 	/* now do response decryption */
 #ifdef CONFIG_TCG_TPM2_HMAC
 	if (auth->attrs & TPM2_SA_ENCRYPT) {
-		/* need key and IV */
-		tpm2_kdfa(auth, auth->session_key, SHA256_DIGEST_SIZE + auth->passphrase_len,
-			  "CFB", auth->tpm_nonce, auth->our_nonce,
-			  AES_KEY_BYTES + AES_BLOCK_SIZE, auth->scratch);
+		tpm2_derive_cfb_key_iv(auth, auth->tpm_nonce, auth->our_nonce);
 
 		if (parm_len < sizeof(len) ||
 		    !tpm_buf_read_u16(buf, &offset_p, &len) ||
@@ -772,7 +745,7 @@ static int tpm2_parse_start_auth_session(struct tpm2_auth *auth,
 	tot_len -= TPM_HEADER_SIZE;
 
 	/* should have handle plus nonce */
-	if (tot_len != 4 + 2 + sizeof(auth->tpm_nonce))
+	if (tot_len != 4 + 2 + auth->digest_size)
 		return -EINVAL;
 
 	if (!tpm_buf_read_u32(buf, &offset, &auth->handle))
@@ -781,12 +754,12 @@ static int tpm2_parse_start_auth_session(struct tpm2_auth *auth,
 	if (!tpm_buf_read_u16(buf, &offset, &val))
 		return -EIO;
 
-	if (val != sizeof(auth->tpm_nonce))
+	if (val != auth->digest_size)
 		return -EINVAL;
-	memcpy(auth->tpm_nonce, &buf->data[offset], sizeof(auth->tpm_nonce));
+	memcpy(auth->tpm_nonce, &buf->data[offset], val);
 	/* now compute the session key from the nonces */
 	tpm2_kdfa(auth, auth->salt, sizeof(auth->salt), "ATH",
-		  auth->tpm_nonce, auth->our_nonce, sizeof(auth->session_key), auth->session_key);
+		  auth->tpm_nonce, auth->our_nonce, auth->digest_size, auth->session_value);
 
 	return 0;
 }
@@ -872,9 +845,9 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 	/* bind key handle */
 	tpm_buf_append_u32(buf, TPM2_RH_NULL);
 	/* nonce caller */
-	get_random_bytes(auth->our_nonce, sizeof(auth->our_nonce));
-	tpm_buf_append_u16(buf, sizeof(auth->our_nonce));
-	tpm_buf_append(buf, auth->our_nonce, sizeof(auth->our_nonce));
+	get_random_bytes(auth->our_nonce, auth->digest_size);
+	tpm_buf_append_u16(buf, auth->digest_size);
+	tpm_buf_append(buf, auth->our_nonce, auth->digest_size);
 
 	/* append encrypted salt and squirrel away unencrypted in auth */
 	rc = tpm_buf_append_salt(buf, chip, auth);
-- 
2.47.3

