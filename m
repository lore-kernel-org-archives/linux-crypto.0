Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255005;
	b=NP8DU7yc9pVb+Q/mJMMQDzGkdNQ8Vqzh2YR9m3mxTOUd6qJHGeUAtC7leAW3s3cUknAK
	 wBW8ac+TusFS0qbKcW7MEOjKPFFdBzghMBui+FNbUY83dGi+q0Y9s5HRFik0yqglbUzoV
	 1HONMnDJjal7qJhGI/aaLf84az1E4JIfmMCsxivpE8Whdj1y+eOs+dAxq4bC0JpWxWStN
	 6zX20YNVjLcglgVX5AoRJEdF2LMfHcaQxn3fXtAOwaXGmdqBzW1jJzcWNg6YTmu+S+7M/
	 z3eCgG+eUhaYbIIZjtt2lGOr5CTis+fHmIi018BF0f94nS/v5tUtXkbt2yIvnnxEwPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255005;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=l/q8g3CBZ1idrzRm2sxUeBnlTkCr9FnQSo+AnnuK5nM=;
	b=hcyy82mVTJZ28Bjosq4A2Uqttpt9JRJ9knxy7HIk+vNSu4d2XwNJtV0td0PnZeqxtJ24
	 XW+Onrx43o/OvvC+Ok10uzYv+d2S9//7q0wfPw8VmgoJQVvXhYeDMKBe5LKzSIyEJnIj8
	 vst/3bdQJr4I3tXiGnoBKTMwDGruZ2XsKAuiRWsh0guMFza1fY97QscACMKXqCobqJNWT
	 hwUrR+Dv+pQeCJEItjaNQmxz67tF0ZCqvxwDMd7b8TFp7lXNou037eXLIjP2w7xa2J79n
	 +/qQmhg8C4PBfuEVAPMI2nN/OQKYw/EgAIPAMrtbJW11KdFLZZlFKDqhTJdZ1XLxBpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5g3qZi9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CFC606A329;
	Mon, 14 Dec 2026 13:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5g3qZi9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD40D1F00936;
	Mon, 14 Dec 2026 13:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255005;
	bh=l/q8g3CBZ1idrzRm2sxUeBnlTkCr9FnQSo+AnnuK5nM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F5g3qZi9SVmkSH0iZ1mDkmvmR+3rVqp1bbH5LzQN5QU3Gq2i2zsM2tb9bq0MGNTZg
	 Ddg0rDgqt8Vv7cIwWRj/L51SLei0Alcy1EXILRSlKMg+NJ2AAQ+quOOZzgx4yp9VeG
	 S4KtF9DrFsHX44joaqHBQvwtSlDjrFjlmYK55UOBnxEXQjOFeIbKFEwqRnrPQBL6QO
	 KGh92Wr1/FbjUNYGUsIXpLcMBEQbh/NfJRQul89yRe26UW0+9IJxjAJOXGpXuBZuE4
	 NZyKPwtDt2NbsUEhQWTxRjeYDNCsg8Se4SVXCYDek8uXARc3XdHqF4hBdjxpRu1Z40
	 kfm6ve6BB0yCQ==
From: Imre Kaloz <kaloz@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-crypto@vger.kernel.org,
	linux-mips@vger.kernel.org
Subject: [PATCH 4/4] lib/crypto: mips: Re-enable Octeon SHA code on little-endian kernels
Date: Mon, 14 Dec 2026 14:29:52 +0100
Message-ID: <20261214132952.11288-5-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214132952.11288-1-kaloz@kernel.org>
References: <20261214132952.11288-1-kaloz@kernel.org>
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

The Octeon SHA-1, SHA-256 and SHA-512 code now writes the message and
the state to COP2 correctly on little-endian kernels, so enable it
there again. This reverts commit dd2a4edb26e1 ("lib/crypto: mips:
Disable Octeon SHA code on little-endian kernels").

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 lib/crypto/Kconfig | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/crypto/Kconfig b/lib/crypto/Kconfig
index 1a5ca6409756..eb9fbafab17c 100644
--- a/lib/crypto/Kconfig
+++ b/lib/crypto/Kconfig
@@ -233,7 +233,7 @@ config CRYPTO_LIB_SHA1_ARCH
 	depends on CRYPTO_LIB_SHA1 && !UML
 	default y if ARM
 	default y if ARM64
-	default y if MIPS && CPU_CAVIUM_OCTEON && CPU_BIG_ENDIAN
+	default y if MIPS && CPU_CAVIUM_OCTEON
 	default y if PPC
 	default y if S390
 	default y if SPARC64
@@ -251,7 +251,7 @@ config CRYPTO_LIB_SHA256_ARCH
 	depends on CRYPTO_LIB_SHA256 && !UML
 	default y if ARM && !CPU_V7M
 	default y if ARM64
-	default y if MIPS && CPU_CAVIUM_OCTEON && CPU_BIG_ENDIAN
+	default y if MIPS && CPU_CAVIUM_OCTEON
 	default y if PPC && SPE
 	default y if RISCV && 64BIT && TOOLCHAIN_HAS_VECTOR_CRYPTO && \
 		     RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS
@@ -271,7 +271,7 @@ config CRYPTO_LIB_SHA512_ARCH
 	depends on CRYPTO_LIB_SHA512 && !UML
 	default y if ARM && !CPU_V7M
 	default y if ARM64
-	default y if MIPS && CPU_CAVIUM_OCTEON && CPU_BIG_ENDIAN
+	default y if MIPS && CPU_CAVIUM_OCTEON
 	default y if RISCV && 64BIT && TOOLCHAIN_HAS_VECTOR_CRYPTO && \
 		     RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS
 	default y if S390
-- 
2.47.3

