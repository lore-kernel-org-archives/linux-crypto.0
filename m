Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466094;
	b=TlmHyyVf/ne/zp03o6bdyNtabimsU8D6IR5IoO63DI5PjMzLWArTPcboa4ZK/pGwan4I
	 aF9ZNLIUOIwdBBZOhW9EkXF2A3Y2O/SL3gVFVl2MyWopgYj6QzNVutT+cHeSKVaEhznf7
	 40IOdJ+GX4DD4k5Lh3Eb9PsKYmIgOBsN+glmzQlYdXKLj5/PppoqK2dfpvsWm5RUHixkQ
	 VVJXNi8DMfuI/0cJKV9tP4BscOLN68QtA8E91BUQxUHkfp1GZisnumL8Hdi6qoZIPB085
	 75DkbFHP99Lzxg3csF28yqsFPUHJHvJhCgbT2KJ8DKzn3fCEoGRMRhIudpZ63dNdBKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466094;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vVIeNzbb5AXsJBJD7EdmWGRsV+erJWZem1aA8l4VQH4=;
	b=MBin4tFgrX1GUju0omCDOdYuQcir61sHf1XIoByODfHFgD4+OZG6BcVGNzsfzFfIhJHM
	 NU49NayJ5cuZTiIV10D+GvUBnuzfTAaqatuTrst3cAphDhC5DgXMulWHGOql/MNlgjqWD
	 YhINaofRWQ4uRHtVG1+T9pkxAAXeII/TBNdBw0yoKne4UIJWSuivsplcqZf+Lw5VDbg+E
	 5LQdHbuuVlfGNr4XuEQC3G6u8DR3oswY9YGGdyrh2ciPeQDxAc4dBX1s3wcqUOJXeFFoh
	 Ki+HFTVW8FNcmP85uEZ7lTQnd6Ib9S7BavvYR8T/CB10TmBpULH9WZjL6T2oZaKK4Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ayi1sV/P";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0CE36606A321;
	Thu, 17 Dec 2026 00:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayi1sV/P
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2E70D1F00936;
	Thu, 17 Dec 2026 00:08:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466093;
	bh=vVIeNzbb5AXsJBJD7EdmWGRsV+erJWZem1aA8l4VQH4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ayi1sV/P3EfwgbsKmlEVHF5gSaYDJfDnE5PwQRiX19tK4WHlAWxZ3yRWDWboRqQWH
	 bSp8XLMGSyBy9oR816jnve55zap/somqWmsU8rrFBCISHglYUoDeXUT1JAt0Xqb+Xo
	 hzUhLew0H8AmlOs4ldv8VIbrLZig0nO4kgVTgx+CCmssGXWlTBCK+ehTCSPX7VZENe
	 SbVBapBEzaoTkM3fOp81qbVeJMfcMizENOxO7sUOSXp+3/psO1cqAe8BTos16Y72sn
	 eAeOA3z1zypyRpMmHJt5I7/pSh28XHCVkjbYHF4pkhJZFj1SGffFKAIu8yXIpLYms2
	 uTArJrdz9FRtg==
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
	stable@vger.kernel.org
Subject: [PATCH v4 01/37] KEYS: trusted: Validate public_len before reading key attributes
Date: Thu, 17 Dec 2026 02:07:26 +0200
Message-ID: <20261217000802.3450604-2-jarkko@kernel.org>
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

tpm2_load_cmd() reads the 32-bit objectAttributes field at pub + 4
without checking that public_len is at least 8 bytes. Reject blobs with
public_len < 8 before dereferencing pub + 4.

Cc: stable@vger.kernel.org
Fixes: e5fb5d2c5a03 ("security: keys: trusted: Make sealed key properly interoperable")
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 security/keys/trusted-keys/trusted_tpm2.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 30188a0ec676..621f8ffba17e 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -425,6 +425,9 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 	if (private_len + 2 + public_len + 2 > blob_len)
 		return -E2BIG;
 
+	if (public_len < 8)
+		return -EINVAL;
+
 	pub = blob + 2 + private_len + 2;
 	/* key attributes are always at offset 4 */
 	attrs = get_unaligned_be32(pub + 4);
-- 
2.47.3

