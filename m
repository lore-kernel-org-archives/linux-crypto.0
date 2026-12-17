Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551584;
	b=aGbpXVjTWsswnbeQbvkvJvV2bM3LsdIxgW0TmR1/jdt0KF8fyplhURjAs82bJTfJCa8M
	 LG8YJWvnVUqNLgL7xJy9UvrJ9MdKELxnkl3MFDNFUeXgeXjum9Qto4onGHaHmsc23AgCi
	 Auak09XHRZ1R+qV8gV7RN9PpdkejftsvzkwyDg9zNdeRNG81OcRp3QKbgOpU+u49ne4ES
	 uwBNYMOo6GPFlCmoTjQ1S/VxSiETirAeSfVpldU69Hoau2a/smEK9+Tj7wIgu2eC7UuEJ
	 89LESLzFmBAuqpNxuPFKQco0LLy9LHJaYcBT4krgZjBl5tphzMVklZ3vwa5jS5w9/qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551584;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=S/IStI3Z1GlxtHEC/3iq7/Dh0qPkt/0lw4IVyeVpeeg=;
	b=duUCxh0ItbByHEfkaUsLePw3S6nKdzCgEvPL1ENopduPqNDd4Hv006Gc7TEDvaZBaOsO
	 2OESzODMudwmSjOppJDoS1PremZjsJxvbFqglMBOQJPFZ/vQtWfXw06X/Ufw8ajCTvwjq
	 RK252SB2E39y/E7lfAbX6ZnfuUxTrW3wXD7AB1D7Wlm3EjNWMR4kjpquJhI+DnJxiYC76
	 JOZb74a3OE08nrVYWcAlu4622IbDM5ZjqfBQhQnFjwroSJX+tX4GBwMxU3szEqeYE1V1Q
	 bFVvlYYkY/gfnRNH5XKsLQM/1LhxIzM6/zHCma1AAevsy5IvebKB4g1CjuHCB3KVg6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWRV6AKD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id EC247606A31D;
	Thu, 17 Dec 2026 23:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWRV6AKD
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E89CE1F000DE;
	Thu, 17 Dec 2026 23:53:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551583;
	bh=S/IStI3Z1GlxtHEC/3iq7/Dh0qPkt/0lw4IVyeVpeeg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NWRV6AKDVe9DRGVf2AZPRCr43JKfWtUcBvv/Ek3hbnXTYT9cXVHLuhKfoS2tETrmU
	 d8K41h8QH5ofG7fZZK6ow6t5XqoeJpPV8ft+HdkkWQWH+jAq2OhFDYyW7NNvaAB8+5
	 D+pjqoeHddS7elBLpS1wj+VAT9fSdeDoqhpJ5/0YGhKY9w7N7/JBWiYATO2Q3aI9Xn
	 oFoA2GeHziXT7djynMzqWzfNtQBkQ8r4ii9WVv2MSseLEpdHmISpxDZuaiez7zKtmq
	 zdJ8Da3n4ryx7wm5EAHKHzysnMUU5a+A9oOoFSnZoqDGusZnHLjEpG2dHfuxU20Erf
	 p3JcLqwyO1BgA==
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
Subject: [PATCH v5 28/38] tpm2-sessions: Add policy sessions using the object name algorithm
Date: Fri, 18 Dec 2026 01:50:56 +0200
Message-ID: <20261217235106.2732079-29-jarkko@kernel.org>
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

A policy session follows the object's Name algorithm, not the hash used
for bus protection. For example, a SHA-384 object can use a SHA-256
salting primary:

  KDFe (salt):         SHA-256
  KDFa (session key):  SHA-384
  PolicyAuthValue:     HMAC-SHA-384

Share TPM2_StartAuthSession and validate the handle and nonce before
publishing them. Track policy sessions only for PolicyAuthValue. Keep
command authorization values and AES keys out of the session cache
between commands.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm2-cmd.c               |   7 +-
 drivers/char/tpm/tpm2-sessions.c          | 457 +++++++++++-----------
 include/linux/tpm.h                       |  16 +-
 security/keys/trusted-keys/trusted_tpm2.c |   6 +-
 4 files changed, 225 insertions(+), 261 deletions(-)

diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index 436b0b74cba5..187545b8676d 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -237,15 +237,12 @@ int tpm2_get_random(struct tpm_chip *chip, u8 *dest, size_t max)
 	if (err)
 		return err;
 
-	tag = tpm2_chip_auth(chip) ? TPM2_ST_SESSIONS : TPM2_ST_NO_SESSIONS;
+	tag = tpm2_integrity_enabled(chip) ? TPM2_ST_SESSIONS : TPM2_ST_NO_SESSIONS;
 	tpm_buf_init(buf, tag, TPM2_CC_GET_RANDOM);
 
 	for (;;) {
 		if (tag == TPM2_ST_SESSIONS)
-			tpm_buf_append_hmac_session(chip,
-						    TPM2_SA_ENCRYPT |
-						    TPM2_SA_CONTINUE_SESSION,
-						    NULL, 0);
+			tpm_buf_append_hmac_session(chip, TPM2_SA_ENCRYPT, NULL, 0);
 		tpm_buf_append_u16(buf, num_bytes);
 
 		err = tpm_transmit_cmd(chip, offsetof(struct tpm2_get_random_out, buffer),
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index dd872b548e50..4354131f22a3 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -32,55 +32,37 @@
 #define AES_KEY_BYTES	AES_KEYSIZE_128
 #define AES_KEY_BITS	(AES_KEY_BYTES*8)
 
-/*
- * This is the structure that carries all the auth information (like
- * session handle, nonces, session key and auth) from use to use it is
- * designed to be opaque to anything outside.
- */
+/* Cached session state and the authorization for the current command. */
 struct tpm2_auth {
 	u32 handle;
-	/*
-	 * This has two meanings: before tpm_buf_fill_hmac_session()
-	 * it marks the offset in the buffer of the start of the
-	 * sessions (i.e. after all the handles).  Once the buffer has
-	 * been filled it markes the session number of our auth
-	 * session so we can find it again in the response buffer.
-	 *
-	 * The two cases are distinguished because the first offset
-	 * must always be greater than TPM_HEADER_SIZE and the second
-	 * must be less than or equal to 5.
-	 */
-	u32 session;
+	u32 response_session; /* One-based, zero before HMAC calculation. */
 	u16 hash_alg;
 	u16 digest_size;
 	u8 our_nonce[TPM2_MAX_DIGEST_SIZE];
 	u8 tpm_nonce[TPM2_MAX_DIGEST_SIZE];
 	/* sessionValue = sessionKey (empty if unsalted) || authValue */
 	u8 session_value[2 * TPM2_MAX_DIGEST_SIZE];
+	u16 session_key_len;
 	u16 session_value_len;
-	/* saved session attributes: */
 	u8 attrs;
 	bool has_rhandle;
 	__be32 ordinal;
-	bool salted;
 
-	/*
-	 * memory for three authorization handles.  We know them by
-	 * handle, but they are part of the session by name, which
-	 * we must compute and remember
-	 */
-	u8 name[AUTH_MAX_NAMES][TPM2_MAX_NAME_SIZE];
-	u16 name_size_tbl[AUTH_MAX_NAMES];
-#ifdef CONFIG_TCG_TPM2_HMAC
-	/* Reuse the salt storage for the key and IV after session setup. */
+	/* Session setup consumes the salt before the first command adds Names. */
 	union {
 		u8 salt[TPM2_MAX_DIGEST_SIZE];
-		u8 scratch[AES_KEY_BYTES + AES_BLOCK_SIZE];
+		struct {
+			u16 size;
+			u8 data[TPM2_MAX_NAME_SIZE];
+		} names[AUTH_MAX_NAMES];
 	};
-	struct aes_enckey aes_key;
-#endif
 };
 
+static unsigned int tpm2_session_offset(const struct tpm_buf *buf)
+{
+	return TPM_HEADER_SIZE + buf->handles * sizeof(u32);
+}
+
 /**
  * tpm_buf_append_name() - Append a handle and store TPM name
  * @chip:	TPM chip to use.
@@ -101,21 +83,19 @@ int tpm_buf_append_name(struct tpm_chip *chip, u32 handle,
 			const void *name, u16 name_size)
 {
 	struct tpm_buf *buf = tpm_chip_buf(chip);
-	struct tpm2_auth *auth;
-	int slot;
+	struct tpm2_auth *auth = chip->auth;
+	unsigned int slot = buf->handles;
 
-	if (!tpm2_chip_auth(chip)) {
+	if (!auth) {
 		tpm_buf_append_handle(buf, handle);
 		return 0;
 	}
 
-	slot = (tpm_buf_length(buf) - TPM_HEADER_SIZE) / 4;
 	if (slot >= AUTH_MAX_NAMES) {
 		dev_err(&chip->dev, "too many handles\n");
 		goto err;
 	}
-	auth = chip->auth;
-	if (auth->session != tpm_buf_length(buf)) {
+	if (tpm2_session_offset(buf) != tpm_buf_length(buf)) {
 		dev_err(&chip->dev, "session state malformed\n");
 		goto err;
 	}
@@ -123,10 +103,9 @@ int tpm_buf_append_name(struct tpm_chip *chip, u32 handle,
 		dev_err(&chip->dev, "name too long: %u\n", name_size);
 		goto err;
 	}
-	tpm_buf_append_u32(buf, handle);
-	auth->session += 4;
-	memcpy(auth->name[slot], name, name_size);
-	auth->name_size_tbl[slot] = name_size;
+	tpm_buf_append_handle(buf, handle);
+	memcpy(auth->names[slot].data, name, name_size);
+	auth->names[slot].size = name_size;
 	return 0;
 
 err:
@@ -135,10 +114,10 @@ int tpm_buf_append_name(struct tpm_chip *chip, u32 handle,
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_name);
 
-static void tpm_buf_append_auth(struct tpm_buf *buf, const u8 *passphrase, int passphrase_len)
+static void tpm_buf_append_auth(struct tpm_buf *buf, const u8 *passphrase,
+				unsigned int passphrase_len)
 {
-	/* offset tells us where the sessions area begins */
-	int offset = buf->handles * 4 + TPM_HEADER_SIZE;
+	unsigned int offset = tpm2_session_offset(buf);
 	u32 len = 9 + passphrase_len;
 
 	if (tpm_buf_length(buf) != offset) {
@@ -172,47 +151,41 @@ static void tpm_buf_append_auth(struct tpm_buf *buf, const u8 *passphrase, int p
  * decrypts the first response parameter.
  */
 void tpm_buf_append_hmac_session(struct tpm_chip *chip, u8 attributes,
-				 const u8 *passphrase, int passphrase_len)
+				 const u8 *passphrase, unsigned int passphrase_len)
 {
 	struct tpm_buf *buf = tpm_chip_buf(chip);
-	struct tpm2_auth *auth;
-	u16 key_len;
+	unsigned int offset = tpm2_session_offset(buf);
+	struct tpm2_auth *auth = chip->auth;
 	u32 len;
 
-	if (!tpm2_integrity_enabled(chip) && !tpm2_chip_auth(chip)) {
+	if (WARN_ON_ONCE(passphrase_len > TPM2_MAX_DIGEST_SIZE ||
+			 (passphrase_len && !passphrase))) {
+		buf->flags |= TPM_BUF_INVALID;
+		return;
+	}
+
+	if (!tpm2_integrity_enabled(chip) && !auth) {
 		tpm_buf_append_auth(buf, passphrase, passphrase_len);
 		return;
 	}
 
 	buf->flags |= TPM_BUF_HMAC;
-	auth = chip->auth;
 	if (!auth)
 		return;
 
-	/* The first write to /dev/tpm{rm0} will flush the session. */
-	attributes |= TPM2_SA_CONTINUE_SESSION;
-
-	/*
-	 * The Architecture Guide requires us to strip trailing zeros
-	 * before computing the HMAC
-	 */
-	while (passphrase && passphrase_len > 0 && passphrase[passphrase_len - 1] == '\0')
+	/* The TPM excludes trailing zeros from the HMAC key. */
+	while (passphrase_len && !passphrase[passphrase_len - 1])
 		passphrase_len--;
 
-	auth->attrs = attributes;
-	key_len = auth->salted ? auth->digest_size : 0;
-	if (WARN_ON_ONCE((unsigned int)passphrase_len > TPM2_MAX_DIGEST_SIZE)) {
-		buf->flags |= TPM_BUF_INVALID;
-		return;
-	}
-	auth->session_value_len = key_len + passphrase_len;
+	auth->attrs = attributes | TPM2_SA_CONTINUE_SESSION;
+	auth->session_value_len = auth->session_key_len + passphrase_len;
 	if (passphrase_len)
-		memcpy(auth->session_value + key_len, passphrase, passphrase_len);
+		memcpy(auth->session_value + auth->session_key_len, passphrase, passphrase_len);
 
-	if (auth->session != tpm_buf_length(buf)) {
+	if (offset != tpm_buf_length(buf)) {
 		/* we're not the first session */
-		len = get_unaligned_be32(&buf->data[auth->session]);
-		if (4 + len + auth->session != tpm_buf_length(buf)) {
+		len = get_unaligned_be32(&buf->data[offset]);
+		if (sizeof(len) + len + offset != tpm_buf_length(buf)) {
 			WARN(1, "session length mismatch, cannot append");
 			buf->flags |= TPM_BUF_INVALID;
 			return;
@@ -220,7 +193,7 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, u8 attributes,
 
 		/* add our new session */
 		len += 9 + 2 * auth->digest_size;
-		put_unaligned_be32(len, &buf->data[auth->session]);
+		put_unaligned_be32(len, &buf->data[offset]);
 	} else {
 		tpm_buf_append_u32(buf, 9 + 2 * auth->digest_size);
 	}
@@ -276,11 +249,23 @@ static void tpm2_kdfa(const struct tpm2_auth *auth, const u8 *key, u32 key_len,
 	memzero_explicit(block, sizeof(block));
 }
 
-static void tpm2_derive_cfb_key_iv(struct tpm2_auth *auth, const u8 *newer,
-				   const u8 *older)
+static void tpm2_crypt_parameter(const struct tpm2_auth *auth, u8 *data, u16 len,
+				 bool encrypt)
 {
+	const u8 *newer = encrypt ? auth->our_nonce : auth->tpm_nonce;
+	const u8 *older = encrypt ? auth->tpm_nonce : auth->our_nonce;
+	u8 key_iv[AES_KEY_BYTES + AES_BLOCK_SIZE];
+	struct aes_enckey key;
+
 	tpm2_kdfa(auth, auth->session_value, auth->session_value_len, "CFB",
-		  newer, older, sizeof(auth->scratch), auth->scratch);
+		  newer, older, sizeof(key_iv), key_iv);
+	aes_prepareenckey(&key, key_iv, AES_KEY_BYTES);
+	if (encrypt)
+		aescfb_encrypt(&key, data, data, len, key_iv + AES_KEY_BYTES);
+	else
+		aescfb_decrypt(&key, data, data, len, key_iv + AES_KEY_BYTES);
+	aes_zeroize_enckey(&key);
+	memzero_explicit(key_iv, sizeof(key_iv));
 }
 
 /* KDFe produces one digest using the salting key's Name algorithm. */
@@ -409,30 +394,22 @@ static void tpm2_auth_hmac(const struct tpm2_auth *auth, const u8 *hash,
 /**
  * tpm_buf_fill_hmac_session() - finalize the session HMAC
  * @chip: the TPM chip structure
- * @buf: The buffer to be appended
- *
- * This command must not be called until all of the parameters have
- * been appended to @buf otherwise the computed HMAC will be
- * incorrect.
+ * @buf: completed command with space reserved for the HMAC
  *
- * This function computes and fills in the session HMAC using the
- * session key and, if TPM2_SA_DECRYPT was specified, computes the
- * encryption key and encrypts the first parameter of the command
- * buffer with it.
+ * Encrypt the first parameter, if requested, before hashing the command.
  *
- * Ends the authorization session on failure.
+ * Return: 0 on success or -EIO after ending a malformed session.
  */
 int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 {
 	struct tpm_header *head = (struct tpm_header *)buf->data;
-	off_t offset_s = TPM_HEADER_SIZE, offset_p;
+	off_t offset_s = tpm2_session_offset(buf), offset_p;
 	struct tpm2_auth *auth = chip->auth;
 	u8 cphash[TPM2_MAX_DIGEST_SIZE];
 	union tcg_hash_ctx sctx;
-	u32 cc, handles, val;
+	u32 cc, handles, auth_size;
 	u8 *hmac = NULL;
 	u32 attrs;
-	int ret;
 	int i;
 
 	if (!auth)
@@ -446,7 +423,6 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	i = tpm2_find_cc(chip, cc);
 	if (i < 0) {
 		dev_err(&chip->dev, "command 0x%08x not found\n", cc);
-		ret = -EIO;
 		goto err;
 	}
 
@@ -454,66 +430,35 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	auth->has_rhandle = attrs & BIT(TPM2_CC_ATTR_RHANDLE);
 
 	handles = (attrs >> TPM2_CC_ATTR_CHANDLES) & GENMASK(2, 0);
-	if (handles > AUTH_MAX_NAMES) {
-		ret = -EIO;
+	if (handles > AUTH_MAX_NAMES || handles != buf->handles)
 		goto err;
-	}
-	offset_s += handles * sizeof(u32);
-
-	if (!tpm_buf_read_u32(buf, &offset_s, &val)) {
-		ret = -EIO;
+	if (!tpm_buf_read_u32(buf, &offset_s, &auth_size) || auth_size > buf->length - offset_s)
 		goto err;
-	}
 
-	/* point offset_p to the start of the parameters */
-	offset_p = offset_s + val;
+	offset_p = offset_s + auth_size;
 	for (i = 1; offset_s < offset_p; i++) {
 		u32 handle;
 		u16 len;
-		u8 a;
+		u8 session_attrs;
 
-		if (!tpm_buf_read_u32(buf, &offset_s, &handle)) {
-			ret = -EIO;
+		if (!tpm_buf_read_u32(buf, &offset_s, &handle) ||
+		    !tpm_buf_read_u16(buf, &offset_s, &len) || len > offset_p - offset_s)
 			goto err;
-		}
-
-		/* nonce (already in auth) */
-		if (!tpm_buf_read_u16(buf, &offset_s, &len)) {
-			ret = -EIO;
+		offset_s += len; /* nonce */
+		if (!tpm_buf_read_u8(buf, &offset_s, &session_attrs) ||
+		    !tpm_buf_read_u16(buf, &offset_s, &len) || len > offset_p - offset_s)
 			goto err;
-		}
 
-		offset_s += len;
-
-		if (!tpm_buf_read_u8(buf, &offset_s, &a)) {
-			ret = -EIO;
-			goto err;
-		}
-
-		if (!tpm_buf_read_u16(buf, &offset_s, &len)) {
-			ret = -EIO;
-			goto err;
-		}
-
-		if (handle == auth->handle && auth->attrs == a) {
+		if (handle == auth->handle && auth->attrs == session_attrs) {
+			if (len != auth->digest_size || hmac)
+				goto err;
 			hmac = &buf->data[offset_s];
-			/*
-			 * save our session number so we know which
-			 * session in the response belongs to us
-			 */
-			auth->session = i;
+			auth->response_session = i;
 		}
-
 		offset_s += len;
 	}
-	if (offset_s != offset_p) {
-		dev_err(&chip->dev, "session length is incorrect\n");
-		ret = -EIO;
-		goto err;
-	}
 	if (!hmac) {
 		dev_err(&chip->dev, "could not find HMAC session\n");
-		ret = -EIO;
 		goto err;
 	}
 
@@ -522,26 +467,17 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	if (auth->attrs & TPM2_SA_DECRYPT) {
 		u16 len;
 
-		tpm2_derive_cfb_key_iv(auth, auth->our_nonce, auth->tpm_nonce);
-
-		if (!tpm_buf_read_u16(buf, &offset_p, &len)) {
-			ret = -EIO;
+		if (!tpm_buf_read_u16(buf, &offset_p, &len) || len > buf->length - offset_p)
 			goto err;
-		}
-
-		aes_prepareenckey(&auth->aes_key, auth->scratch, AES_KEY_BYTES);
-		aescfb_encrypt(&auth->aes_key, &buf->data[offset_p],
-			       &buf->data[offset_p], len,
-			       auth->scratch + AES_KEY_BYTES);
-		/* reset p to beginning of parameters for HMAC */
-		offset_p -= 2;
+		tpm2_crypt_parameter(auth, &buf->data[offset_p], len, true);
 	}
 #endif
 
 	tcg_hash_init(auth->hash_alg, &sctx);
 	tcg_hash_update(auth->hash_alg, &sctx, &head->ordinal, sizeof(head->ordinal));
 	for (i = 0; i < handles; i++)
-		tcg_hash_update(auth->hash_alg, &sctx, auth->name[i], auth->name_size_tbl[i]);
+		tcg_hash_update(auth->hash_alg, &sctx, auth->names[i].data,
+				auth->names[i].size);
 	if (offset_s != tpm_buf_length(buf))
 		tcg_hash_update(auth->hash_alg, &sctx, &buf->data[offset_s],
 				tpm_buf_length(buf) - offset_s);
@@ -551,7 +487,7 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 
 err:
 	tpm2_end_auth_session(chip);
-	return ret;
+	return -EIO;
 }
 
 /**
@@ -580,7 +516,7 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 		goto out_session;
 
 	rc = -EINVAL;
-	if (WARN_ON_ONCE(auth->session >= TPM_HEADER_SIZE))
+	if (WARN_ON_ONCE(!auth->response_session))
 		goto out;
 	if (tag != TPM2_ST_SESSIONS) {
 		dev_err(&chip->dev, "TPM: HMAC response check has no sessions tag\n");
@@ -595,7 +531,7 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 	offset_p = offset_s;
 	offset_s += parm_len;
 	/* skip over any sessions before ours */
-	for (i = 0; i < auth->session - 1; i++) {
+	for (i = 1; i < auth->response_session; i++) {
 		if (!tpm_buf_read_u16(buf, &offset_s, &len))
 			goto out;
 
@@ -645,18 +581,13 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 	/* now do response decryption */
 #ifdef CONFIG_TCG_TPM2_HMAC
 	if (auth->attrs & TPM2_SA_ENCRYPT) {
-		tpm2_derive_cfb_key_iv(auth, auth->tpm_nonce, auth->our_nonce);
-
 		if (parm_len < sizeof(len) ||
 		    !tpm_buf_read_u16(buf, &offset_p, &len) ||
 		    len > parm_len - sizeof(len)) {
 			rc = -EINVAL;
 			goto out;
 		}
-		aes_prepareenckey(&auth->aes_key, auth->scratch, AES_KEY_BYTES);
-		aescfb_decrypt(&auth->aes_key, &buf->data[offset_p],
-			       &buf->data[offset_p], len,
-			       auth->scratch + AES_KEY_BYTES);
+		tpm2_crypt_parameter(auth, &buf->data[offset_p], len, false);
 	}
 #endif
 
@@ -672,18 +603,11 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 		return rc;
 	}
 out_session:
-	if ((auth->attrs & TPM2_SA_CONTINUE_SESSION) == 0) {
-		if (rc)
-			/* manually close the session if it wasn't consumed */
-			tpm2_flush_context(chip, auth->handle);
-
-		kfree_sensitive(auth);
-		chip->auth = NULL;
-	} else {
-		/* reset for next use  */
-		auth->session = TPM_HEADER_SIZE;
-	}
-
+	/* Keep the session key, not the command's authorization value. */
+	memzero_explicit(auth->session_value + auth->session_key_len,
+			 auth->session_value_len - auth->session_key_len);
+	auth->session_value_len = auth->session_key_len;
+	auth->response_session = 0;
 	return rc;
 }
 
@@ -707,38 +631,55 @@ void tpm2_end_auth_session(struct tpm_chip *chip)
 }
 EXPORT_SYMBOL(tpm2_end_auth_session);
 
-#ifdef CONFIG_TCG_TPM2_HMAC
-static int tpm2_parse_start_auth_session(struct tpm2_auth *auth,
-					 struct tpm_buf *buf)
+enum tpm2_session_types {
+	TPM2_SE_HMAC	= 0x00,
+	TPM2_SE_POLICY	= 0x01,
+};
+
+static int tpm2_parse_start_auth_session(struct tpm_chip *chip,
+					 struct tpm2_auth *auth,
+					 enum tpm2_session_types type,
+					 u16 size, u32 *handle)
 {
-	struct tpm_header *head = (struct tpm_header *)buf->data;
-	u32 tot_len = be32_to_cpu(head->length);
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 	off_t offset = TPM_HEADER_SIZE;
-	u16 val;
-
-	/* we're starting after the header so adjust the length */
-	tot_len -= TPM_HEADER_SIZE;
-
-	/* should have handle plus nonce */
-	if (tot_len != 4 + 2 + auth->digest_size)
-		return -EINVAL;
+	u16 nonce_len;
+	u32 session;
 
-	if (!tpm_buf_read_u32(buf, &offset, &auth->handle))
+	if (!tpm_buf_read_u32(buf, &offset, &session))
+		return -EIO;
+	if (tpm2_handle_mso(session) !=
+	    (type == TPM2_SE_POLICY ? TPM2_MSO_POLICY : TPM2_MSO_SESSION))
 		return -EIO;
 
-	if (!tpm_buf_read_u16(buf, &offset, &val))
+	if (!tpm_buf_read_u16(buf, &offset, &nonce_len) ||
+	    nonce_len != size || offset + nonce_len != tpm_buf_length(buf)) {
+		tpm2_flush_context(chip, session);
 		return -EIO;
+	}
 
-	if (val != auth->digest_size)
-		return -EINVAL;
-	memcpy(auth->tpm_nonce, &buf->data[offset], val);
-	/* now compute the session key from the nonces */
-	tpm2_kdfa(auth, auth->salt, auth->digest_size, "ATH",
-		  auth->tpm_nonce, auth->our_nonce, auth->digest_size, auth->session_value);
+	if (handle)
+		*handle = session;
+	if (!auth)
+		return 0;
+
+	auth->handle = session;
+	memcpy(auth->tpm_nonce, &buf->data[offset], nonce_len);
+#ifdef CONFIG_TCG_TPM2_HMAC
+	/* The salt and the policy session can use different hashes. */
+	if (tpm2_integrity_enabled(chip)) {
+		tpm2_kdfa(auth, auth->salt, tcg_hash_digestsize(chip->salt_key->hash_alg),
+			  "ATH", auth->tpm_nonce, auth->our_nonce, auth->digest_size,
+			  auth->session_value);
+		memzero_explicit(auth->salt, sizeof(auth->salt));
+		auth->session_key_len = auth->digest_size;
+	}
+#endif
 
 	return 0;
 }
 
+#ifdef CONFIG_TCG_TPM2_HMAC
 static int tpm2_load_salt_key(struct tpm_chip *chip, u32 *handle)
 {
 	struct tpm2_salt_key *key = chip->salt_key;
@@ -755,84 +696,122 @@ static int tpm2_load_salt_key(struct tpm_chip *chip, u32 *handle)
 	chip->flags |= TPM_CHIP_FLAG_DISABLE;
 	return -ENODEV;
 }
+#endif /* CONFIG_TCG_TPM2_HMAC */
 
-/**
- * tpm2_start_auth_session() - Start or reuse a salted HMAC session
- * @chip: TPM chip
- *
- * Return: 0 on success or if bus protection is disabled, otherwise a
- *         negative error code.
- */
-int tpm2_start_auth_session(struct tpm_chip *chip)
+static int tpm2_start_session(struct tpm_chip *chip, enum tpm2_session_types type,
+			      bool track, u16 hash_alg, u32 *handle)
 {
+	bool salted = track && tpm2_integrity_enabled(chip);
+	unsigned int size = tcg_hash_digestsize(hash_alg);
 	struct tpm_buf *buf = tpm_chip_buf(chip);
-	struct tpm2_auth *auth;
-	u32 salt_handle;
+	u8 nonce[TPM2_MAX_DIGEST_SIZE];
+	u32 salt_handle = TPM2_RH_NULL;
+	u8 *our_nonce = nonce;
 	int rc;
 
-	if (!tpm2_integrity_enabled(chip) || chip->auth)
-		return 0;
+	if (!size)
+		return -EOPNOTSUPP;
 
-	auth = kzalloc_obj(*auth);
-	if (!auth)
-		return -ENOMEM;
+	struct tpm2_auth *auth __free(kfree_sensitive) = track ? kzalloc_obj(*auth) : NULL;
 
-	rc = tpm2_load_salt_key(chip, &salt_handle);
-	if (rc) {
-		kfree_sensitive(auth);
-		return rc;
+	if (track) {
+		if (!auth)
+			return -ENOMEM;
+
+		auth->hash_alg = hash_alg;
+		auth->digest_size = size;
+		our_nonce = auth->our_nonce;
 	}
 
-	auth->session = TPM_HEADER_SIZE;
-	auth->hash_alg = chip->salt_key->hash_alg;
-	auth->digest_size = tcg_hash_digestsize(auth->hash_alg);
-	auth->salted = true;
+#ifdef CONFIG_TCG_TPM2_HMAC
+	if (salted) {
+		rc = tpm2_load_salt_key(chip, &salt_handle);
+		if (rc)
+			return rc;
+	}
+#endif
 
 	tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_START_AUTH_SESS);
-	/* salt key handle */
 	tpm_buf_append_u32(buf, salt_handle);
-	/* bind key handle */
 	tpm_buf_append_u32(buf, TPM2_RH_NULL);
-	/* nonce caller */
-	get_random_bytes(auth->our_nonce, auth->digest_size);
-	tpm_buf_append_u16(buf, auth->digest_size);
-	tpm_buf_append(buf, auth->our_nonce, auth->digest_size);
+	get_random_bytes(our_nonce, size);
+	tpm_buf_append_u16(buf, size);
+	tpm_buf_append(buf, our_nonce, size);
 
-	/* append encrypted salt and squirrel away unencrypted in auth */
-	rc = tpm_buf_append_salt(buf, chip, auth);
-	if (rc) {
-		tpm2_flush_context(chip, salt_handle);
-		kfree_sensitive(auth);
-		return rc;
+#ifdef CONFIG_TCG_TPM2_HMAC
+	if (salted) {
+		rc = tpm_buf_append_salt(buf, chip, auth);
+		if (rc) {
+			tpm2_flush_context(chip, salt_handle);
+			return rc;
+		}
+	}
+#endif
+	if (!salted)
+		tpm_buf_append_u16(buf, 0);
+
+	tpm_buf_append_u8(buf, type);
+	if (salted) {
+		tpm_buf_append_u16(buf, TCG_ALG_AES);
+		tpm_buf_append_u16(buf, AES_KEY_BITS);
+		tpm_buf_append_u16(buf, TCG_ALG_CFB);
+	} else {
+		tpm_buf_append_u16(buf, TCG_ALG_NULL);
 	}
-	/* session type (HMAC, audit or policy) */
-	tpm_buf_append_u8(buf, 0x00 /* HMAC */);
-
-	/* symmetric encryption parameters */
-	/* symmetric algorithm */
-	tpm_buf_append_u16(buf, TCG_ALG_AES);
-	/* bits for symmetric algorithm */
-	tpm_buf_append_u16(buf, AES_KEY_BITS);
-	/* symmetric algorithm mode (must be CFB) */
-	tpm_buf_append_u16(buf, TCG_ALG_CFB);
-	/* hash algorithm for session */
-	tpm_buf_append_u16(buf, auth->hash_alg);
+	tpm_buf_append_u16(buf, hash_alg);
 
 	rc = tpm_ret_to_err(tpm_transmit_cmd(chip, 0, "TPM2_StartAuthSession"));
 	if (!rc)
-		rc = tpm2_parse_start_auth_session(auth, buf);
-	tpm2_flush_context(chip, salt_handle);
+		rc = tpm2_parse_start_auth_session(chip, auth, type, size, handle);
+	if (salted)
+		tpm2_flush_context(chip, salt_handle);
+	if (!rc && auth)
+		chip->auth = no_free_ptr(auth);
+	return rc;
+}
 
-	if (rc == TPM2_RC_SUCCESS) {
-		chip->auth = auth;
+/**
+ * tpm2_start_auth_session() - Start or reuse a salted HMAC session
+ * @chip: TPM chip
+ *
+ * Return: 0 on success or if bus protection is disabled, otherwise a
+ *         negative error code.
+ */
+int tpm2_start_auth_session(struct tpm_chip *chip)
+{
+	if (!tpm2_integrity_enabled(chip) || chip->auth)
 		return 0;
-	}
 
-	kfree_sensitive(auth);
-	return rc;
+	return tpm2_start_session(chip, TPM2_SE_HMAC, true, chip->salt_key->hash_alg, NULL);
 }
 EXPORT_SYMBOL(tpm2_start_auth_session);
 
+/**
+ * tpm2_start_policy_session() - Start a policy session
+ * @chip: TPM chip
+ * @auth_value: Track the session for PolicyAuthValue HMAC authorization
+ * @hash_alg: Name algorithm of the object to authorize
+ * @handle: Returned policy session handle
+ *
+ * A tracked session replaces the chip's cached authorization session. It is
+ * salted when bus protection is enabled. The caller must end it with
+ * tpm2_end_auth_session() before calling tpm_put_ops(). An untracked session
+ * remains unsalted and must be flushed with tpm2_flush_context().
+ *
+ * Context: Sleepable context with chip operations held via tpm_try_get_ops().
+ *
+ * Return: 0 on success or a negative error code.
+ */
+int tpm2_start_policy_session(struct tpm_chip *chip, bool auth_value, u16 hash_alg, u32 *handle)
+{
+	if (auth_value)
+		tpm2_end_auth_session(chip);
+
+	return tpm2_start_session(chip, TPM2_SE_POLICY, auth_value, hash_alg, handle);
+}
+EXPORT_SYMBOL_GPL(tpm2_start_policy_session);
+
+#ifdef CONFIG_TCG_TPM2_HMAC
 /**
  * tpm2_sessions_init() - Create and save the salting primary when requested
  * @chip: TPM chip
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index 6d19e7fb212b..f8edb07f6c1b 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -290,25 +290,13 @@ static inline bool tpm2_integrity_enabled(const struct tpm_chip *chip)
 	return IS_ENABLED(CONFIG_TCG_TPM2_HMAC) && chip->salt_key;
 }
 
-static inline struct tpm2_auth *tpm2_chip_auth(struct tpm_chip *chip)
-{
-	return chip->auth;
-}
-
 int tpm_buf_append_name(struct tpm_chip *chip, u32 handle,
 			const void *name, u16 name_size);
 void tpm_buf_append_hmac_session(struct tpm_chip *chip, u8 attributes,
-				 const u8 *passphrase, int passphrase_len);
+				 const u8 *passphrase, unsigned int passphrase_len);
 
-#ifdef CONFIG_TCG_TPM2_HMAC
 int tpm2_start_auth_session(struct tpm_chip *chip);
-#else
-static inline int tpm2_start_auth_session(struct tpm_chip *chip)
-{
-	return 0;
-}
-#endif
-
+int tpm2_start_policy_session(struct tpm_chip *chip, bool auth_value, u16 hash_alg, u32 *handle);
 void tpm2_end_auth_session(struct tpm_chip *chip);
 int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name);
 
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 3edf551deb6e..4b68bac9925c 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -573,9 +573,9 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 		tpm_buf_append_u16(buf, private->blobauth_len);
 		tpm_buf_append(buf, private->blobauth, private->blobauth_len);
 
-		if (tpm2_chip_auth(chip))
-			tpm_buf_append_hmac_session(chip, TPM2_SA_ENCRYPT,
-						    NULL, 0);
+		/* Keep the response encryption key independent of the authValue. */
+		if (tpm2_integrity_enabled(chip))
+			tpm_buf_append_hmac_session(chip, TPM2_SA_ENCRYPT, NULL, 0);
 	}
 
 	rc = tpm_transmit_cmd(chip, 6, "TPM2_Unseal");
-- 
2.47.3

