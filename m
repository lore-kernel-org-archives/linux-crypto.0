Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454885;
	b=zcSVEqd2Vjz/l1iT7meBxVha3x8FDtIDXfbj7BwVKV2d3vuEHlyiECWF3x6hoDKKqUgG
	 QJse3NNydmnPxdQhiIE6CeW2QqZ553vcFyP3soXYMzl4mOua34VwRU/iI9JMHUd+CvOP1
	 SeCyEU4xj02ZJy/hFcVAVz+cLO3bGsxpSWKToWoaAhC5rqG6iyCTiMzeLG1+yxOUP39N9
	 UGt2MPeAhRs8VLmWCSg6KSJLlxYZt6j56q38jK6yaLyoo0MxT0v7HMVPG2qzaoLOD/loI
	 Asfe41QiFIYQ7eGl8zobt38YcH3AUtydbT2ZvEndlXYzxfhiEy8PHILM870wLrxoEPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454885;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zznQ3eIIt4MXzH550xMn/VqtHsMWKy2RUWA2dY4XBXs=;
	b=y9csDWYRmfJiGWxyq8OA2/icNcesbLhCgCsiKtnlxntA2q+Rb1s/kkG3fWB8mxsX3x1A
	 9eARW7p5lTr7zU3TF97ZQEdXGisv3yCWmLo1LwAa5hMy2Oburk67jWK+PJPlnwEQn5ssy
	 SRDE3ApulxjWiCf6NvMIOmfI5MMtt4Wr2SGwdYf+cqBpuRKbm0R9ITUvi8fhgyBarth0C
	 urY3DSt+5xu8dwBlWW1fmqJrXoMbaxp36GLVo4UyUS9D+APOq2Og8ajuNRbKOeZMhoeT3
	 Uk1JvXfFs2rpDF2jn54cdBQ+CKmiUgsR8dTolt4AvzADA4Syig+NIq4iuxlJ1NdIl2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Huv7tFaR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B06F4606A6BE;
	Wed, 16 Dec 2026 21:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Huv7tFaR
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8D73E1F01568;
	Wed, 16 Dec 2026 21:01:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454885;
	bh=zznQ3eIIt4MXzH550xMn/VqtHsMWKy2RUWA2dY4XBXs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Huv7tFaR72SkTEQ/AnPe7vGWi448Y+aX3XY4RcKpOSpnCpNxrPhs+MYQQjNZ4MUGs
	 LxdklsZ90mKQCZBCjAqiHXQiwG6tddhu0DiKp3NwxjYgyONdbHggDAQhJGef9/UOx8
	 xd2ctKU3Ah9A6TYQYScOq3jLznLISrE1MGcTL8dfoUe2ylnm6NyRcq6yBliyW6MQ1v
	 hTk0bYiYSLbgSKn/T3JvJteLJJodhuGUArCsHYlPCjdOAnxCJYMEPtfTXq5LW7MJp2
	 JbOQ4n5DRh4uXs7SeRaVw6ki6Zz/XGV/hP5LqVIh8m13oarskcVurSRsJ4dpNksflS
	 XBJ9EVvaMnrrg==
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
	stable@vger.kernel.org
Subject: [PATCH v3 01/37] KEYS: trusted: Validate public_len before reading key attributes
Date: Wed, 16 Dec 2026 23:00:35 +0200
Message-ID: <20261216210111.2704474-2-jarkko@kernel.org>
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

tpm2_load_cmd() reads the 32-bit objectAttributes field at pub + 4
without checking that public_len is at least 8 bytes. Reject blobs with
public_len < 8 before dereferencing pub + 4.

Cc: stable@vger.kernel.org
Fixes: e5fb5d2c5a03 ("security: keys: trusted: Make sealed key properly interoperable")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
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

