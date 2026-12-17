Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466186;
	b=ioXJvjGOhCfn7UuUy/TgvS4oOfcp3n4/m8tWW271/IFH4rLnfudOxlsldcrTexraH03n
	 xmtF0UTXlIIY3X7MtdIrI6khHwzGCzls4z0VqpSEIfKyuVb1sDVbM+QjJFYFGUCvt8ati
	 F/E7YrAQvR0KZkmGY/KQ3ivbcYa3yzZxKm7LvIpP3MrUv55r86znWlMzy1Wy2mBaCx2Zh
	 B1WXeTAWOciR4ByJuV7DVU1GpE3CmlHqyOXgO90WYvAtLuhaVJiJ8oDbP9WRKZhzxQ6Ar
	 wjZBfU/f0BLPmhhaRBQFspaUBlfRTQ34cMmR4ceDyENAi6c9NUnEvEhL8jqE1046RTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466186;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xaE+H7uTGRlGA8TgJtfB62QJpIiZYM4rmWGyAO7zkMk=;
	b=Kv+tlpjXgqUI75+OmhE9ZJRFWChHV76I7CsZyqurEEhHNOsxLhoEyN06ZRXxre6YYqY/
	 p+tU3XGGzGNsHMGpq/31mGBUtLVgVezp4/i2bwrVn98G6zesRIiLQVKTtgm61EvAxYXj9
	 Yb2EnaXWGI4lGbu4y5OjdY63BTu0zco2SmsshJmsSCdEhvmPrwX9qLObpXcSEJgo9G5qq
	 8zHVFOjHi9gAtz5LzvELWlF4VJWlmq87lC+Wt+clyGfvGCaJSVeVWGAxRUVITJJt0CRUH
	 21jwMKpSS3iLXcra37+nApql1XDOneZtUmUKtG6ZKkxpA4Ls+j8fCAEHEplS4Chrk6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhuJbe5s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7C4E6606A6A9;
	Thu, 17 Dec 2026 00:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhuJbe5s
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 689071F01565;
	Thu, 17 Dec 2026 00:09:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466186;
	bh=xaE+H7uTGRlGA8TgJtfB62QJpIiZYM4rmWGyAO7zkMk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FhuJbe5svv9hZj//gQYoYl3b6zw2TJl4rnxjdvBiiJ5GYznoL6uw/RFmBcGzpigue
	 /looRe+9mWAbIOGjr/sk5L56dyi/QF28vO9UGnnEGbktjMpENXs8b0fpIEe4JGQsPh
	 ru1D/rSi/F5XP4+J600SlLvlxoGdbeXr2f2zPlanHbNhMqNEGrb85qBDS2ZNJKeKPa
	 nMZ8Hs47K8TZ5XSsRpDdduTkW351SK/0PumBml/5ZxyS/HSvRpRUbcEAWyxIQ+Y+jm
	 5gSIhiCs0K1TCbMWHhF9yArRavs9SWLJzmUj0xeBogTdIH516i3N79NLh+A0qZnzgF
	 5vqzNmatM/Tag==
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
Subject: [PATCH v4 25/37] tpm2-sessions: Add policy sessions using the object name algorithm
Date: Thu, 17 Dec 2026 02:07:50 +0200
Message-ID: <20261217000802.3450604-26-jarkko@kernel.org>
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

A policy session must use the authorized object's name algorithm. Share
TPM2_StartAuthSession with HMAC sessions and support SHA-1, SHA-256,
SHA-384 and SHA-512. Publish the session only after checking the handle and
nonce.

Only PolicyAuthValue needs struct tpm2_auth for the unseal HMAC. For other
policies, return just the handle and keep the cached HMAC session available
for response encryption.

Derive the command offset from the buffer handle count. Keep only the
response session number in the authorization state. Let the primary
parser check the cached NULL primary name when recreating the salt key.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm2-sessions.c | 306 ++++++++++++++++---------------
 include/linux/tpm.h              |   9 +-
 2 files changed, 158 insertions(+), 157 deletions(-)

diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 3127b3c610a0..e7ce19ee52b8 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -73,18 +73,7 @@
  */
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
@@ -119,6 +108,11 @@ struct tpm2_auth {
 	u16 name_size_tbl[AUTH_MAX_NAMES];
 };
 
+static unsigned int tpm2_session_offset(const struct tpm_buf *buf)
+{
+	return TPM_HEADER_SIZE + buf->handles * sizeof(u32);
+}
+
 /**
  * tpm_buf_append_name() - Append a handle and store TPM name
  * @chip:	TPM chip to use.
@@ -138,23 +132,21 @@ int tpm_buf_append_name(struct tpm_chip *chip, u32 handle,
 			const void *name, u16 name_size)
 {
 	struct tpm_buf *buf = tpm_chip_buf(chip);
-	struct tpm2_auth *auth;
-	int slot;
+	struct tpm2_auth *auth = chip->auth;
+	unsigned int slot = buf->handles;
 	int ret;
 
-	if (!tpm2_chip_auth(chip)) {
+	if (!auth) {
 		tpm_buf_append_handle(buf, handle);
 		return 0;
 	}
 
-	slot = (tpm_buf_length(buf) - TPM_HEADER_SIZE) / 4;
 	if (slot >= AUTH_MAX_NAMES) {
 		dev_err(&chip->dev, "too many handles\n");
 		ret = -EIO;
 		goto err;
 	}
-	auth = chip->auth;
-	if (auth->session != tpm_buf_length(buf)) {
+	if (tpm2_session_offset(buf) != tpm_buf_length(buf)) {
 		dev_err(&chip->dev, "session state malformed\n");
 		ret = -EIO;
 		goto err;
@@ -164,8 +156,7 @@ int tpm_buf_append_name(struct tpm_chip *chip, u32 handle,
 		ret = -EIO;
 		goto err;
 	}
-	tpm_buf_append_u32(buf, handle);
-	auth->session += 4;
+	tpm_buf_append_handle(buf, handle);
 	memcpy(auth->name[slot], name, name_size);
 	auth->name_size_tbl[slot] = name_size;
 	return 0;
@@ -178,8 +169,7 @@ EXPORT_SYMBOL_GPL(tpm_buf_append_name);
 
 static void tpm_buf_append_auth(struct tpm_buf *buf, const u8 *passphrase, int passphrase_len)
 {
-	/* offset tells us where the sessions area begins */
-	int offset = buf->handles * 4 + TPM_HEADER_SIZE;
+	unsigned int offset = tpm2_session_offset(buf);
 	u32 len = 9 + passphrase_len;
 
 	if (tpm_buf_length(buf) != offset) {
@@ -216,17 +206,17 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, u8 attributes,
 				 const u8 *passphrase, int passphrase_len)
 {
 	struct tpm_buf *buf = tpm_chip_buf(chip);
-	struct tpm2_auth *auth;
+	unsigned int offset = tpm2_session_offset(buf);
+	struct tpm2_auth *auth = chip->auth;
 	u16 key_len;
 	u32 len;
 
-	if (!IS_ENABLED(CONFIG_TCG_TPM2_HMAC) && !tpm2_chip_auth(chip)) {
+	if (!IS_ENABLED(CONFIG_TCG_TPM2_HMAC) && !auth) {
 		tpm_buf_append_auth(buf, passphrase, passphrase_len);
 		return;
 	}
 
 	buf->flags |= TPM_BUF_HMAC;
-	auth = chip->auth;
 	if (!auth)
 		return;
 
@@ -250,10 +240,10 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, u8 attributes,
 	if (passphrase_len)
 		memcpy(auth->session_value + key_len, passphrase, passphrase_len);
 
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
@@ -261,7 +251,7 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, u8 attributes,
 
 		/* add our new session */
 		len += 9 + 2 * auth->digest_size;
-		put_unaligned_be32(len, &buf->data[auth->session]);
+		put_unaligned_be32(len, &buf->data[offset]);
 	} else {
 		tpm_buf_append_u32(buf, 9 + 2 * auth->digest_size);
 	}
@@ -497,7 +487,7 @@ static int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	auth->has_rhandle = attrs & BIT(TPM2_CC_ATTR_RHANDLE);
 
 	handles = (attrs >> TPM2_CC_ATTR_CHANDLES) & GENMASK(2, 0);
-	if (handles > AUTH_MAX_NAMES) {
+	if (handles > AUTH_MAX_NAMES || handles != buf->handles) {
 		ret = -EIO;
 		goto err;
 	}
@@ -540,11 +530,7 @@ static int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 
 		if (handle == auth->handle && auth->attrs == a) {
 			hmac = &buf->data[offset_s];
-			/*
-			 * save our session number so we know which
-			 * session in the response belongs to us
-			 */
-			auth->session = i;
+			auth->response_session = i;
 		}
 
 		offset_s += len;
@@ -625,7 +611,7 @@ static int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *bu
 		goto out_session;
 
 	rc = -EINVAL;
-	if (WARN_ON_ONCE(auth->session >= TPM_HEADER_SIZE))
+	if (WARN_ON_ONCE(!auth->response_session))
 		goto out;
 	if (tag != TPM2_ST_SESSIONS) {
 		dev_err(&chip->dev, "TPM: HMAC response check has no sessions tag\n");
@@ -640,7 +626,7 @@ static int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *bu
 	offset_p = offset_s;
 	offset_s += parm_len;
 	/* skip over any sessions before ours */
-	for (i = 0; i < auth->session - 1; i++) {
+	for (i = 1; i < auth->response_session; i++) {
 		if (!tpm_buf_read_u16(buf, &offset_s, &len))
 			goto out;
 
@@ -728,8 +714,7 @@ static int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *bu
 		kfree_sensitive(auth);
 		chip->auth = NULL;
 	} else {
-		/* reset for next use  */
-		auth->session = TPM_HEADER_SIZE;
+		auth->response_session = 0;
 	}
 
 	return rc;
@@ -815,158 +800,181 @@ void tpm2_end_auth_session(struct tpm_chip *chip)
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
+
+	if (handle)
+		*handle = session;
+	if (!auth)
+		return 0;
 
-	if (val != auth->digest_size)
-		return -EINVAL;
-	memcpy(auth->tpm_nonce, &buf->data[offset], val);
-	/* now compute the session key from the nonces */
-	tpm2_kdfa(auth, auth->salt, sizeof(auth->salt), "ATH",
-		  auth->tpm_nonce, auth->our_nonce, auth->digest_size, auth->session_value);
+	auth->handle = session;
+	memcpy(auth->tpm_nonce, &buf->data[offset], nonce_len);
+#ifdef CONFIG_TCG_TPM2_HMAC
+	if (auth->salted)
+		tpm2_kdfa(auth, auth->salt, sizeof(auth->salt), "ATH",
+			  auth->tpm_nonce, auth->our_nonce, auth->digest_size, auth->session_value);
+#endif
 
 	return 0;
 }
 
+#ifdef CONFIG_TCG_TPM2_HMAC
 static int tpm2_load_null(struct tpm_chip *chip, u32 *null_key)
 {
-	unsigned int offset = 0; /* dummy offset for null seed context */
-	u8 name[SHA256_DIGEST_SIZE + 2];
-	u32 tmp_null_key;
+	unsigned int offset = 0;
 	int rc;
 
-	rc = tpm2_load_context(chip, chip->null_key_context, &offset,
-			       &tmp_null_key);
-	if (rc != -EINVAL) {
-		if (!rc)
-			*null_key = tmp_null_key;
-		goto err;
-	}
-
-	/* Try to re-create null key, given the integrity failure: */
-	rc = tpm2_create_primary(chip, TPM2_RH_NULL, &tmp_null_key, name);
-	if (rc)
-		goto err;
-
-	/* Return null key if the name has not been changed: */
-	if (!memcmp(name, chip->null_key_name, sizeof(name))) {
-		*null_key = tmp_null_key;
+	rc = tpm2_load_context(chip, chip->null_key_context, &offset, null_key);
+	/* Recreating the primary also verifies its name against the cached one. */
+	if (rc == -EINVAL)
+		rc = tpm2_create_primary(chip, TPM2_RH_NULL, null_key, NULL);
+	if (!rc)
 		return 0;
-	}
 
-	/* Deduce from the name change TPM interference: */
-	dev_err(&chip->dev, "null key integrity check failed\n");
-	tpm2_flush_context(chip, tmp_null_key);
-	rc = -ENODEV;
-
-err:
-	if (rc) {
-		chip->flags |= TPM_CHIP_FLAG_DISABLE;
-		rc = -ENODEV;
-	}
-	return rc;
+	chip->flags |= TPM_CHIP_FLAG_DISABLE;
+	return -ENODEV;
 }
+#endif /* CONFIG_TCG_TPM2_HMAC */
 
-/**
- * tpm2_start_auth_session() - Create an a HMAC authentication session
- * @chip:	A TPM chip
- *
- * Loads the ephemeral key (null seed), and starts an HMAC authenticated
- * session. The null seed is flushed before the return.
- *
- * Returns zero on success, or a POSIX error code.
- */
-int tpm2_start_auth_session(struct tpm_chip *chip)
+static int tpm2_start_session(struct tpm_chip *chip, enum tpm2_session_types type,
+			      bool track, u16 hash_alg, u32 *handle)
 {
+	bool salted = track && IS_ENABLED(CONFIG_TCG_TPM2_HMAC);
+	unsigned int size = tcg_hash_digestsize(hash_alg);
 	struct tpm_buf *buf = tpm_chip_buf(chip);
-	struct tpm2_auth *auth;
-	u32 null_key;
+	u8 nonce[TPM2_MAX_DIGEST_SIZE];
+	u32 null_key = TPM2_RH_NULL;
+	u8 *our_nonce = nonce;
 	int rc;
 
-	if (chip->auth) {
-		dev_dbg_once(&chip->dev, "auth session is active\n");
-		return 0;
-	}
+	if (!size)
+		return -EOPNOTSUPP;
 
-	auth = kzalloc_obj(*auth);
-	if (!auth)
-		return -ENOMEM;
+	struct tpm2_auth *auth __free(kfree_sensitive) = track ? kzalloc_obj(*auth) : NULL;
 
-	rc = tpm2_load_null(chip, &null_key);
-	if (rc) {
-		kfree_sensitive(auth);
-		return rc;
+	if (track) {
+		if (!auth)
+			return -ENOMEM;
+
+		auth->hash_alg = hash_alg;
+		auth->digest_size = size;
+		auth->salted = salted;
+		our_nonce = auth->our_nonce;
 	}
 
-	auth->session = TPM_HEADER_SIZE;
-	auth->hash_alg = TCG_ALG_SHA256;
-	auth->digest_size = SHA256_DIGEST_SIZE;
-	auth->salted = true;
+#ifdef CONFIG_TCG_TPM2_HMAC
+	if (salted) {
+		rc = tpm2_load_null(chip, &null_key);
+		if (rc)
+			return rc;
+	}
+#endif
 
 	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_NO_SESSIONS, TPM2_CC_START_AUTH_SESS);
-	/* salt key handle */
 	tpm_buf_append_u32(buf, null_key);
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
-		tpm2_flush_context(chip, null_key);
-		kfree_sensitive(auth);
-		return rc;
+#ifdef CONFIG_TCG_TPM2_HMAC
+	if (salted) {
+		rc = tpm_buf_append_salt(buf, chip, auth);
+		if (rc) {
+			tpm2_flush_context(chip, null_key);
+			return rc;
+		}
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
+	}
+	tpm_buf_append_u16(buf, hash_alg);
 
 	rc = tpm_ret_to_err(tpm_transmit_cmd(chip, 0, "TPM2_StartAuthSession"));
 	if (!rc)
-		rc = tpm2_parse_start_auth_session(auth, buf);
-	tpm2_flush_context(chip, null_key);
+		rc = tpm2_parse_start_auth_session(chip, auth, type, size, handle);
+	if (salted)
+		tpm2_flush_context(chip, null_key);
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
+ * Return: 0 on success or if bus protection is disabled, or a negative errno.
+ */
+int tpm2_start_auth_session(struct tpm_chip *chip)
+{
+	if (!IS_ENABLED(CONFIG_TCG_TPM2_HMAC) || chip->auth)
 		return 0;
-	}
 
-	kfree_sensitive(auth);
-	return rc;
+	return tpm2_start_session(chip, TPM2_SE_HMAC, true, TCG_ALG_SHA256, NULL);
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
+ * Return: 0 on success or a negative errno.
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
 static int tpm2_create_null_primary(struct tpm_chip *chip)
 {
 	u32 null_key;
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index 93dd1770f32b..5773b20ed031 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -295,15 +295,8 @@ int tpm_buf_append_name(struct tpm_chip *chip, u32 handle,
 void tpm_buf_append_hmac_session(struct tpm_chip *chip, u8 attributes,
 				 const u8 *passphrase, int passphrase_len);
 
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
 
-- 
2.47.3

