Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466113;
	b=AhFpG3m+2EE+gN3Tk+FFSYUctrp5clwHJvujKswKqTFvRaaK2sG0oH5sr/67V3VoU2CJ
	 C28YrsGexJ/L9WO6LBtWwcmwggqeb+TbWwcav8NEIgIqqDmqf2t2mdeA1yk4f/tqp1xC5
	 xUBW8ogfxPODoVcLsg0Jjuj7J2Abdt9sGy5SZ2AKSRfQu6ZMIc1e0EixZNXCw5/hcExNA
	 IeaRtCsq9aK4xG2EKj9Bp3ZMXOcKMMsTREpW4WOuA1tnz9IRDBH22quqFSfsbeK15P03N
	 69sHN9sjkTtciC2hLwC2KTbuzYumLtZIsj4YuqCR3eW0Nm/49kYGQODsyXFT9q+LqHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466113;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=G7ksi6tbxU6Z9aTe0Q1T5/vcoKIQlKaBUx6LLjhsBHU=;
	b=Oi2Yef5UyeCUsZshZJ4sv0UO4Yn2TYg0ZWbRjNLmz4Vw1WhtDpOTcQpffzBrUrVCgr9u
	 triBEHNa85aL1w4Y0KALEprGnag0zQYpVvCtcbF84+njA93162a7Ut5uRt+Ux8IayCBrI
	 nK7jTCq5Dw2ZKLprGu873qPxQYcOpXtLrDcSiftR3Meo7ia78VeFvfyEgRDUD5opjN6VF
	 Bw3Jpi1d6ODARPmJTtUXU4fysYzeItDiVmUdg1poidAs4/1gAccT3ZpYILR5fbe2In0NA
	 RoMsMe7YnTUbIlSg9cKulZxBmJ9v2OHl1KhLYWtJ7fTkfdl0t0Jl/L3B432FnmzIkqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HCTNhAAQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 6150A606A322;
	Thu, 17 Dec 2026 00:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HCTNhAAQ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4EAEC1F01565;
	Thu, 17 Dec 2026 00:08:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466113;
	bh=G7ksi6tbxU6Z9aTe0Q1T5/vcoKIQlKaBUx6LLjhsBHU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HCTNhAAQ3X+yivi0DE5p/JeGwyLqrDIcBQfka9NPtcWxuhvXiMaeOy0auvr8TW0lK
	 +YNHYFiAiahmWELIMOazvdu/mBzV25ydhMOhX9/AfTvvjdIkffb0oMnQZr1SaDt+u/
	 0qKvKyyOtEXToXIR28d50QBLVguRLGKIWLLEiP3eAhx0dykhG/uMqnitSc+i1syVkL
	 D1pMQTxeV5RZQRfUlSs/fA2TO5zcRn690qtbTtDN73Hw89FUPOn3v94AA7+5ClU4c/
	 OtixG/nU1SWcv9Ar7nL27UrxSRX4CYkB/yVOosx0UZruvJBxTynbd6HfXcjYh+ycx5
	 6UoMdXfXkS7sg==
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
	Sumit Garg <sumit.garg@kernel.org>,
	Jonathan McDowell <noodles@earth.li>
Subject: [PATCH v4 06/37] KEYS: trusted: Inline tpm2_buf_append_auth()
Date: Thu, 17 Dec 2026 02:07:31 +0200
Message-ID: <20261217000802.3450604-7-jarkko@kernel.org>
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

