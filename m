Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454934;
	b=iXvj2nxowkWJS5gTkKcGRaJZNkZ3UlEdvFqq7CIK53juYOlI3slE4lwuaKRIxdTghU6a
	 5OM6dPoauM3chp2MF3bDQDif4OKHXfZ1qnD5O8dEjvHit2e4K3iCTW/YKFxThW66TDI3R
	 xM4agW2ZVsynlWkbVcxE/kP1Zz5mtBuOIbdM0SxqU68pLQQk/kIdN9F+rbBEuAm/Wg5c/
	 YO8hwP3WXNyUPrhcdqCJK2+cIBnoiEWFz0rnd0qMGryU2nl5Qy2h9MQIX1E/eVBVvl40r
	 O7yzeup1O8MVsILtoL4qIhwma9t1w0LZnV7wgQ51mNUuul3TAPefSw5OTrUUpPExMCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454934;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ky8zgswMVVQrU3qgWA6IUN4CVHiVlabSlr4+bTsP/aM=;
	b=cQeIn3YOMNtrXpnyQW/ZgkRvmvnmQup2FuDYe3G5ASe37ec5K734bvapGtzWPqUU6iKx
	 1PxaIz6NuzyW5ZoXr89Xa3LmKPwvTTUvUP2PGUR75sjHwg+KOvVqP2f8EwQP9145/HjGC
	 CjQGHBLEV82ifRF+bOpP7loaOecAxjqiNK12aqZN+vtJBNEHEvWlCAd+9O1u+OslKx6hv
	 yshFsAHUrt9XxJRHr0oPLaC9c25xnIpo5zNOhY4um8aQazecb5roeSqM36oFn9SFlzllc
	 CXh/PVVsNyr9cDehZA5C23u4XAeNs2Kn0Hb5fcnFxjN85cW4Chr9LYIVukygdgc4TKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7qm6RDj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BA6F0606B13C;
	Wed, 16 Dec 2026 21:02:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7qm6RDj
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1125E1F0156E;
	Wed, 16 Dec 2026 21:02:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454934;
	bh=ky8zgswMVVQrU3qgWA6IUN4CVHiVlabSlr4+bTsP/aM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c7qm6RDjoWUrwKiJ5d1mndaGxfci35OFKdN/fpkiHUDUQA0cDhPyvwz4rKOBc6FpF
	 BIaf9etxg7f0mPOx/vcWrQ9QaUi6cl9JOL4l2MezrUqjpp0XbEvxqAc3Phm/3PmNwv
	 1pIIrWMO0wDNSFSh6r7qVCGE1gPWgEQbh9xCR1HGLJbgEb2Lt+80D0d6FgKTodPWOF
	 d6iACZZD3ms+sxzf66dVnsCUz34WmbOvKc28AuavMDKHUEAvFt1TxDDWrIVeLJiwDq
	 he1eN36jKnngl0rLeIVkoMglSMrtBX1HbPaFSSMjmj2tIFA8lht34ZqSogaHb5JBoL
	 +ovs/VpgoxfHQ==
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
	Sumit Garg <sumit.garg@kernel.org>
Subject: [PATCH v3 14/37] KEYS: trusted: Accept short TPMKey unseal payloads
Date: Wed, 16 Dec 2026 23:00:48 +0200
Message-ID: <20261216210111.2704474-15-jarkko@kernel.org>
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

The kernel applies the 32-byte minimum for new keys to unsealed TPMKey data
too. For example, with an empty-auth parent at 0x81000042, the TPM returns
four bytes but the kernel rejects them with -EFAULT:

  tpm2sh seal 81000042 sha256 --data 01020304 -O short.pem
  tpm2sh load --kernel short-key -I short.pem 81000042

Accept 1 to 128 bytes of plaintext when unsealing an ASN.1 TPMKey. Keep the
32-byte minimum for new keys and legacy blobs.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/keys/trusted-keys/trusted_tpm2.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index edd10ea9052a..fe17834effc1 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -439,7 +439,7 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 	struct tpm_buf *buf = tpm_chip_buf(chip);
 	u8 blob_name[TPM2_MAX_NAME_SIZE];
 	u16 blob_name_size = 0;
-	u16 data_len;
+	unsigned int data_len;
 	u8 *data;
 	int rc;
 
@@ -490,9 +490,11 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 
 	rc = tpm_transmit_cmd(chip, 6, "TPM2_Unseal");
 	if (!rc) {
+		unsigned int min_len = payload->old_format ? MIN_KEY_SIZE : 1;
+
 		data_len = be16_to_cpup(
 			(__be16 *)&buf->data[TPM_HEADER_SIZE + 4]);
-		if (data_len < MIN_KEY_SIZE ||  data_len > MAX_KEY_SIZE)
+		if (data_len < min_len || data_len > MAX_KEY_SIZE)
 			return -EFAULT;
 
 		if (tpm_buf_length(buf) < TPM_HEADER_SIZE + 6 + data_len)
-- 
2.47.3

