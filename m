Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551488;
	b=fQsRjlzXLt4MqGHb0SbAGdwFqLCpRnvMV385Cpfg3OHUX1k9Cui2MXdUb9VPSMVDJgyp
	 4m1whTfItjvlFzkzyaf5iHLGYFpoF+GdoBRTp7JWMRCVQCjzODXFjnkzFPhhPhag7nmyj
	 zA7776/yDvlcpIxb1jqIwUuG9Ei9ggIHJc73HY6Pqik9EgmV0tQaxiyBlv0zt9Cb2r2Lk
	 2ob1OLFRFMFrYEWRb9/7oYVjQp1RcpJTnkIp7/dRah5m+N37VIqD2qFFyizBmfxYPMfn7
	 DNTPCrYmAYDZ3ecAMp9Fa8J0ZWb2JfmdfcBBgfWutqCA8vzXFUczX7fwk0pvCXwCE7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551488;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XqcqKTuHEALOX+1lk9TiFnFHpGlqJPdtx8Acc8qaSFI=;
	b=QbwsoEFofJmj8gwTmbWMW6wNngmykq4Wwh5yBIknjSjFulBtrQDdUVD1cjf0mDltCgQR
	 jTv6vb7ao9386Xz/QHCnyN2LT7Y+/eLFSdAzZY9Vra0fHGIAjQh7x53eiodCYxoAmAy06
	 lHcJ/h6O4q0Bs8q6s+aGhDj3T+yr6oMIHZXpfBiPYzBVU+5jnxlJiqVkrW96P/knQWRPq
	 QBKCNo/KqEK1pONzKjScdXUjEiwBT+K7L8A1KxniM3Hkn01TBJ4NSz3oSXs1oOFq3oZrj
	 rGG9dKzgFf61apPTjz4CQKrFv1VyM+uQF+isjMVe/zivsnWvy/LakHwFtOVgyloHZeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSPaJHcc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7C88D606A33C;
	Thu, 17 Dec 2026 23:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSPaJHcc
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 67FF51F00AEF;
	Thu, 17 Dec 2026 23:51:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551488;
	bh=XqcqKTuHEALOX+1lk9TiFnFHpGlqJPdtx8Acc8qaSFI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KSPaJHcchla4Z3r28AFfhgKgI/ADpSVxe/9PpZsBWerES6f45vTzesZi4ffVcX8l0
	 eal1DCP8gRSZ5AALCrOGqgwh2oj8IlkrIIjyatWcKA91UbqXwzEou9GloiFjZCUBbE
	 25u9LohfYQBEf/rpICvsXIt0WuxLcuGsIn//NHr3y2IBrIiVHqPVlVGycJ56yJCji0
	 E2r+o9c+XrJMFr5p3x7aXsqXgWsoskecPBEvTdDtXb+uk/CoSjSTKGaLh8ENPSE6gY
	 yKgprLhUXLsoxrivS33u6i6vJGBRwt7RWUpB65VP2VvhukB1GG4h2Xy4AOr3cOXesq
	 CPoYJjuwarr6w==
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
	Jonathan McDowell <noodles@meta.com>
Subject: [PATCH v5 03/38] KEYS: trusted: Always use TPM2_ST_SESSIONS for TPM2_Unseal
Date: Fri, 18 Dec 2026 01:50:31 +0200
Message-ID: <20261217235106.2732079-4-jarkko@kernel.org>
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

