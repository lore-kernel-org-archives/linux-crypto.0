Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551499;
	b=YcBX5xGVtnPveEaztEVaNIz5pCgrU1ORpuvQFYn6ps7Xgg4sO2wvJVN0XMx7e54gkKYz
	 mzUC13Taltuk0qv9Ea2q3oguzf/usMiQOGNWIBnMqLu+BrVpZTmlb3Q/GnDU26YS60Eae
	 k2G5KSYtMYEzmU4F2fpT10MdR8TCCZlNtRqe/d6jvbTrTdFmik3NsxSoBbBkL95TXCrx5
	 qV70ctgfj+nhoFEub+UtXXYn5ygRWsiWCOHhvFkc8CNc6TQp46H/JArAen8kwk3Z27pJV
	 puK3mwH2EucxH6cDprX4HStewE0Oswn9OggQL++k9qduTx2m4/EM9zak/PMzUTNUbMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551499;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=G7ksi6tbxU6Z9aTe0Q1T5/vcoKIQlKaBUx6LLjhsBHU=;
	b=eu8uuvTLmERi7tpDABozwnPoNNGvJH1NEyQ/SCpTGWEP3S8MK8vBMoLrjIcf5neSZt+6
	 qewrIgBDfbcEh3pC6kAMvyNYZMjij3JkHrBqtin89omo5OnGB2EThxH3nf2hIblE/gLjN
	 FpEN3ip8gxGmHcqRHZoz/wntVbTXs46+2fx0en52QorbcmCXssxjGv867qrk0+kcBGOnj
	 btFxl/BMmcpWppQbvSheaZDYFkJnSy831udfOgH2QtUebVqtiIXcQg3H7eLX8k7rdNhEA
	 nD60IQbDXn/D10Oo17w6YbgQRFbBTd7JcpMJt53iFtrHgjymXxe8D+1FmXLx+yVVCyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dyy/ESoE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C52D7606A323;
	Thu, 17 Dec 2026 23:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dyy/ESoE
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B691B1F000D9;
	Thu, 17 Dec 2026 23:51:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551499;
	bh=G7ksi6tbxU6Z9aTe0Q1T5/vcoKIQlKaBUx6LLjhsBHU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dyy/ESoEYctz3zplMAnGQ+9yCPTLf4bq11o0NCLPfiTwQ8ipT4rBaXI3+WS2nNW07
	 S5QgZoRNI3dIqEzKcRBGPqR9TNeySXmp3zetn9RxO2NmWRu9uBANuOGqKV/DfU5uZP
	 HAd53rbfMZfiejcQD0PLWtnyS36J2TksGAgFfbYeU5jHZUPt4qIJp8XU3GBZhIrEYI
	 0gigV1YPYJy6hpcNxBGcITb7MwftoDCkEFHgyt42lGDM3lWA64e0KWX8dGprql0YL/
	 2Xvs8SGjKDK6Lu4TnGfOAhT8SWcprFXdunmMsvGASRZie6Vy9Er6TXkA4ZH4v8rT6E
	 FHC5JNObUafKA==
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
	Jonathan McDowell <noodles@earth.li>
Subject: [PATCH v5 06/38] KEYS: trusted: Inline tpm2_buf_append_auth()
Date: Fri, 18 Dec 2026 01:50:34 +0200
Message-ID: <20261217235106.2732079-7-jarkko@kernel.org>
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

tpm2_buf_append_auth() has one caller and most arguments are constant.
Append the authorization fields directly at the call site.

Reviewed-by: Jonathan McDowell <noodles@earth.li>
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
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

