Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454904;
	b=Ks0TPnHlP+VE0cq5M79rpnqCgf2BmRkpB88IKwRGTrciCZzgGai9fZBe3Qvmw++R1o40
	 j4yk+C1Gt+hkCMtF8uWAc4Yn2OPEN91h1n1jNzJB8zzUB7LLgr5C3NOc++4CwzHn4FAcB
	 wVW9V+q4OCeThXYl0RMpZl14CQEbHDoK3McoEyprZ1olxyNJQvMQXQ9UtxmbFFRCO/ck2
	 q5aREQGiO8BvusFWa/j8sLxvZCuEHPpYlWa73IcUEl8RLZ4FHgVm/vnlW2zwmklvjB5ue
	 WZAHji5HMUlv4VTn83aCnb7pur/mBlF1YEZD7W2DIDm+49Z979favOaWnb81G0n7wrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454904;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TAQahcgbTVOEBnajycClNbZ5IUU+/sKe/K3pNih3fxs=;
	b=4RglISjwaCS+EKit7gfoPuzEZtwutTI/zV+xgli5HwA8d/oB+NDbDKO4KdvRLhIhU03Z
	 SbsnyRiy+N4AgYC8ciVwTmKUay/lcboUsFVf11psX01/WRj0Zp+R382N8WT2R2L1IBJjr
	 IiKMmQ9YKOxObhrx7z22njPw5Ie5c8x8GZYj5aDUSnZ8a0bbwTJsxOif9Av6E8j7ExIlk
	 0aeXlkoHybFyqn4GR3cB9kj+r4vJ9k0q4Cr8L7udNFzwFUdRh+PiqDuoOlBDZlWi4gjpu
	 7ZnuKU0JbtAPSglkZyoUaZAhWHGHS+ZelCdmz9OPDdLoGNJ5OtSikTMKK1fK85l0ZtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POJPOBLu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A13C4606A326;
	Wed, 16 Dec 2026 21:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POJPOBLu
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C00BB1F00936;
	Wed, 16 Dec 2026 21:01:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454904;
	bh=TAQahcgbTVOEBnajycClNbZ5IUU+/sKe/K3pNih3fxs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=POJPOBLuzj+e4FNaQTut1hiJw16FhCkJln+zU2w/FWiR0YHo/d8egNGpljVsMM8X+
	 fRG/ZuS6wR+VTy0PF7tFLJ3tys5tL6Ecm6o2Q+xp4tqtpZeIyHdzSXFMNXDukNWUvs
	 8cvDDN16/MduO8/oUb52hBq9aq1FdeYKHYNzsrG8dLn2DpMiUNpK35Ze/pgnaDNwtI
	 yQ/kONEQMHTBYWYrZ+t83SHFsg6p+2nj9nWXECc25xDdxkU6qv6t1ckwgR0+ewMXOP
	 /OTwlO/OqfdStyfVEKgXFJ6zgxBpo3JMgNTPKWnZvuQhmoO0SfjnYNqd2Jm04XzbdZ
	 n9w6jx7Wqo6XA==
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
	Jonathan McDowell <noodles@earth.li>
Subject: [PATCH v3 06/37] KEYS: trusted: Inline tpm2_buf_append_auth()
Date: Wed, 16 Dec 2026 23:00:40 +0200
Message-ID: <20261216210111.2704474-7-jarkko@kernel.org>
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

tpm2_buf_append_auth() has one caller and most arguments are constant.
Append the authorization fields directly at the call site.

Reviewed-by: Jonathan McDowell <noodles@earth.li>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/keys/trusted-keys/trusted_tpm2.c | 40 ++++-------------------
 1 file changed, 7 insertions(+), 33 deletions(-)

diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index df56901cb13d..32d90a1f8357 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -197,36 +197,6 @@ int tpm2_key_priv(void *context, size_t hdrlen,
 	return 0;
 }
 
-/**
- * tpm2_buf_append_auth() - append TPMS_AUTH_COMMAND to the buffer.
- *
- * @buf: an allocated tpm_buf instance
- * @session_handle: session handle
- * @nonce: the session nonce, may be NULL if not used
- * @nonce_len: the session nonce length, may be 0 if not used
- * @attributes: the session attributes
- * @hmac: the session HMAC or password, may be NULL if not used
- * @hmac_len: the session HMAC or password length, maybe 0 if not used
- */
-static void tpm2_buf_append_auth(struct tpm_buf *buf, u32 session_handle,
-				 const u8 *nonce, u16 nonce_len,
-				 u8 attributes,
-				 const u8 *hmac, u16 hmac_len)
-{
-	tpm_buf_append_u32(buf, 9 + nonce_len + hmac_len);
-	tpm_buf_append_u32(buf, session_handle);
-	tpm_buf_append_u16(buf, nonce_len);
-
-	if (nonce && nonce_len)
-		tpm_buf_append(buf, nonce, nonce_len);
-
-	tpm_buf_append_u8(buf, attributes);
-	tpm_buf_append_u16(buf, hmac_len);
-
-	if (hmac && hmac_len)
-		tpm_buf_append(buf, hmac, hmac_len);
-}
-
 /**
  * tpm2_seal_trusted() - seal the payload of a trusted key
  *
@@ -538,9 +508,13 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 		 * could repeat our actions with the exfiltrated
 		 * password.
 		 */
-		tpm2_buf_append_auth(buf, private->policyhandle,
-				     NULL /* nonce */, 0, 0,
-				     private->blobauth, private->blobauth_len);
+		tpm_buf_append_u32(buf, 9 + private->blobauth_len);
+		tpm_buf_append_u32(buf, private->policyhandle);
+		tpm_buf_append_u16(buf, 0);
+		tpm_buf_append_u8(buf, 0);
+		tpm_buf_append_u16(buf, private->blobauth_len);
+		tpm_buf_append(buf, private->blobauth, private->blobauth_len);
+
 		if (tpm2_chip_auth(chip))
 			tpm_buf_append_hmac_session(chip, buf, TPM2_SA_ENCRYPT,
 						    NULL, 0);
-- 
2.47.3

