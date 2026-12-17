Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466101;
	b=Ate7co2lbbZKlKo7S1WkP9Lq+FSzdXqnYSsYSAfbMYTcH0ktd+vxJ0NYGAivFn5ERBMG
	 iLHQ6ZGw6wPjruajonzoq1OeSf1UWPpg2/pxh/EWnce8mNm7XNlTqj51mzcuLrbPX0cRT
	 Mz9Qi5jdf+QWkmymbZC6Fp7DblbxXysVRzRncvY0TgFW+4V0paN1JPmL8NEefIomgQOK8
	 CTDbgLUE7ebV8KqUgPztWXbn9rXzbRx9RRp3Pn+UJlqJt9Ifpjq5IwwtxCLZ0xWAAV5FV
	 zBnlwxbbx1afiNGFudOU7NFXMc+vZKl22r3Bp7zuv2gO4kq7u2g+oRXwRkzg7NCTq0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466101;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XqcqKTuHEALOX+1lk9TiFnFHpGlqJPdtx8Acc8qaSFI=;
	b=nXVIlMLyQSiSY+e469Mh8LHSPWIWd7i05xwnLCynAjBbAVTfOttEgNCql+SAtNi372lC
	 Bz5vpAejeG32huJeN6FJ5WbE3uAg2LfGT6zKdZSODrS/xwDk8UP7YGGMEOl4kSnctQq5c
	 kvvOBraebJ9sRJsQS2VZZJ642U0XVN5q50QzGcQkygKqAlA99QXHEGDR3KM0zv6Mtg1yR
	 0lhxi8U6jujXGLnGf+Iu9xFTLLYv2HWImASzK6+p5Q192yunWl+POxgDih2bxqZoiElgn
	 7x0E2IZYwbmo3XWw1mJezjtHHkl8nt36lYbxSGIDjdn0qo9m5HNK/EyBraBrxqLmJ+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8cs41Oo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A487C606A326;
	Thu, 17 Dec 2026 00:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8cs41Oo
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D43DD1F01567;
	Thu, 17 Dec 2026 00:08:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466101;
	bh=XqcqKTuHEALOX+1lk9TiFnFHpGlqJPdtx8Acc8qaSFI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N8cs41OoWhJiwQcTKGunTqYcim4mcR3n915JP0UlI1b87I7V1NYkFr3mv28cwpEVC
	 K3kvUUTlrKk+OH7uK4SEi47pSuRFDyg91hHmVQYz5JvcBwGzmh5IVnzgoEFOkjG0ul
	 KxizqaVPvWc+15NUvu4LRXPbWZLngofYm8beGs0ilfGNxpVSmVu52UAU+uhbqLAA6s
	 g+85/bzDMJZQvlXMILIrr+w2xOdcJL4XewRO4CJcmK0iK3ufzSeIJaxUH2KLgSm9vF
	 4TcGXK2Kpzs3oSLsxuezyieIqF3QdKxNkAhN3JAtJlGVANrRd7CZBO1Fo9Nxf3Eli0
	 r0kN88Eo6II/A==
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
	Jonathan McDowell <noodles@meta.com>
Subject: [PATCH v4 03/37] KEYS: trusted: Always use TPM2_ST_SESSIONS for TPM2_Unseal
Date: Thu, 17 Dec 2026 02:07:28 +0200
Message-ID: <20261217000802.3450604-4-jarkko@kernel.org>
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

TPM2_Unseal always needs an authorization session. Set TPM2_ST_SESSIONS
unconditionally and drop the unreachable TPM2_ST_NO_SESSIONS branch.

Reviewed-by: Jonathan McDowell <noodles@meta.com>
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 security/keys/trusted-keys/trusted_tpm2.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 621f8ffba17e..df56901cb13d 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -500,10 +500,8 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 			   u32 blob_handle)
 {
 	struct trusted_key_tpm *private = options->private;
-	struct tpm_header *head;
 	struct tpm_buf *buf __free(kfree) = NULL;
 	u16 data_len;
-	int offset;
 	u8 *data;
 	int rc;
 
@@ -543,15 +541,9 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 		tpm2_buf_append_auth(buf, private->policyhandle,
 				     NULL /* nonce */, 0, 0,
 				     private->blobauth, private->blobauth_len);
-		if (tpm2_chip_auth(chip)) {
+		if (tpm2_chip_auth(chip))
 			tpm_buf_append_hmac_session(chip, buf, TPM2_SA_ENCRYPT,
 						    NULL, 0);
-		} else  {
-			offset = buf->handles * 4 + TPM_HEADER_SIZE;
-			head = (struct tpm_header *)buf->data;
-			if (tpm_buf_length(buf) == offset)
-				head->tag = cpu_to_be16(TPM2_ST_NO_SESSIONS);
-		}
 	}
 
 	rc = tpm_buf_fill_hmac_session(chip, buf);
-- 
2.47.3

