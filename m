Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466140;
	b=AWR2VQcz5UlCo23uerBnKXondMDyfPZAP1CYYKcmriCYp1+soj9kwyHaOCQkkvEfHIDd
	 pZVO5QDpzFLKcDcA6T0CMQBrY/+oH38SH7eZekvogCxGE208f9cwdQmOHdslq8Mf9rwEU
	 cRJg1VoMfrHUrp5R0xqIcGWUtl4J/qgHapMwpMOIGhT3ZgmT81paBXuclClIvQBUZirWQ
	 SpvPUR6vvNXtlBIosx7VxkMxMPbRjwQzorUE8fSNZ8yazkRsXgNPFDzh9KFg0+3Gs1p7T
	 biHpXwSJDTp+C7lpUN+3eRw9ScO8fh3iZ6byoWll8SvB3KsZtIdWtpvw9cwAufPK6DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466140;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0be3iuHpHmlq1ztSsi73le9C7w+F8mzplFe42VAm00k=;
	b=TsrIZNg5KgClZ02w3IPdqrNoj4Y58037EE/3WynaLm6ooWcX40igi1Yc7wzJQUwy0V3E
	 b72Q8xWh6FM4/goO6U7gdtnQUKGY8+B1sP3EcnJdSgUZat7XTH23sjYFDICxQZxPWXxYi
	 +OszAqm7eKl1QHzChh70ZahkEfKVSIQULYvct0BZJvp+5kOHhIyPITbyJbIoEe7JJRO5X
	 LAn7I043IV1whRUbvbQ8q5qeo8ar+p/ffy9P+S1BpliGgvTRW+HC4emrQBxiv1dlRNdCE
	 RBm6BjPyfU10XJfWrE2TEWO44V4eCfSGQpBxbDm0Xpp8ZndCY5b3yuwpUaG8vQqhIVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrdocF4+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 463A1606A681;
	Thu, 17 Dec 2026 00:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrdocF4+
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 64C631F0156B;
	Thu, 17 Dec 2026 00:08:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466140;
	bh=0be3iuHpHmlq1ztSsi73le9C7w+F8mzplFe42VAm00k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LrdocF4+s8BabYGqIeVNalI878usg/d/N/XAsIt2QSOv4CiVWNTSfvBr4IY3yxL7o
	 B0EXO+ZgEBucUoWCkshGAEOAx36W9G//SgYXM7I3oCXLmlF+2FxFf1NRbvMNKr+cwv
	 z4hrzeCUWCV8yzF2XgKUSF9hdQvhXhnR2FJ11xBYenqLdwjXo3ysby2hy3vC45cE6q
	 BJ9z8QLFXcj+sibz3Ig082vYGKvWaaNK8CFlIl0uP0mKwQx7mclRiS9IRwnSgViRZ9
	 EyOrFKj0JauhCc+WdMDCz/OSE6iJWY8//DpJm5ctPud7wSyU/HPALzN5y1KTm/GBCA
	 gA86FjDiMA4mg==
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
Subject: [PATCH v4 13/37] KEYS: trusted: Allow TPM2 blobauth up to the largest name digest
Date: Thu, 17 Dec 2026 02:07:38 +0200
Message-ID: <20261217000802.3450604-14-jarkko@kernel.org>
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

The TPM 1.2 authorization buffer limits TPM 2.0 passwords to 20 bytes.
In particular, loading a key with a 32-byte SHA-256 authorization fails
with -EINVAL before the TPM sees the request.

Size both the trusted key buffer and the HMAC session passphrase for
TPM2_MAX_DIGEST_SIZE. Keep the existing 40-character hex encoding and
the TPM 1.2 authorization size unchanged.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm2-sessions.c | 8 +++-----
 include/keys/trusted_tpm.h       | 3 ++-
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 554fbce88bf5..67554d027da0 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -105,17 +105,15 @@ struct tpm2_auth {
 	struct aes_enckey aes_key;
 #endif
 	/*
-	 * the session key and passphrase are the same size as the
-	 * name digest (sha256 again).  The session key is constant
-	 * for the use of the session and the passphrase can change
-	 * with every invocation.
+	 * The session key uses SHA-256. The passphrase can be as long
+	 * as the name digest of the object being authorized.
 	 *
 	 * Note: these fields must be adjacent and in this order
 	 * because several HMAC/KDF schemes use the combination of the
 	 * session_key and passphrase.
 	 */
 	u8 session_key[SHA256_DIGEST_SIZE];
-	u8 passphrase[SHA256_DIGEST_SIZE];
+	u8 passphrase[TPM2_MAX_DIGEST_SIZE];
 	int passphrase_len;
 	/* saved session attributes: */
 	u8 attrs;
diff --git a/include/keys/trusted_tpm.h b/include/keys/trusted_tpm.h
index 9a83269821e5..e099cec33afb 100644
--- a/include/keys/trusted_tpm.h
+++ b/include/keys/trusted_tpm.h
@@ -1,4 +1,5 @@
 /* SPDX-License-Identifier: GPL-2.0 */
+
 #ifndef __TRUSTED_TPM_H
 #define __TRUSTED_TPM_H
 
@@ -10,7 +11,7 @@ struct trusted_key_tpm {
 	u32 keyhandle;
 	unsigned char keyauth[TPM_DIGEST_SIZE];
 	u32 blobauth_len;
-	unsigned char blobauth[TPM_DIGEST_SIZE];
+	unsigned char blobauth[TPM2_MAX_DIGEST_SIZE];
 	u32 pcrinfo_len;
 	unsigned char pcrinfo[MAX_PCRINFO_SIZE];
 	int pcrlock;
-- 
2.47.3

