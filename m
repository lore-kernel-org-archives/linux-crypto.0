Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734377;
	b=AuPcZmRgG8ybzHFHCXZWjPhmTNMm1sT1/yZjvXfwn6YBwjnmJ/837JdRB5MlVPXfZtgI
	 7nYv2M7QRGTpfxJoG9dwo0gdkrMfyg1iS+/HOPGhu+hRP6MeejKSLd74mDP8gyZ13q6Km
	 A0mKCy/CTXgUOXnKuopDH2vo1yJktLcoXrabn95xIwJpP0QiHtk3ikINmEtTrTPBgyM8c
	 gX3+S9z/fvuDvjQ+ToLZSS6xx55nnrXoI/cr1hn3v1EMHzTyPcAncY/25XZKpF+8M5ZMe
	 MzA/hS9/2oOb4TzECowyzuUYAAE+nIt/EMC7Yx7gWGfEp/40IUihR6BQwqStKMpqJOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734377;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=d1UDlLZp6Ex3rXJJ1LnBzs7ifOmaxYHQyKTOJp0mGVo=;
	b=RX1BLjQzwtHTczl18UjzfrGGxm1mL8rhIpRtjOFDm5JArovPjgLIB7TUSXNvxOeDoDbO
	 qpHbx1veqbk1ixrHVesuO2K0xJwapTWodJAeXYtYAc6v0ajH2wmrnF59nWW6EVixamIWZ
	 4c6HcoDz6QrsYwDsIlcSd6Urga4WeTtTI6PqlfVo+AkP383yRo8xmGrRXLB69tEXLcd0M
	 UkqWKPUCsYIMbxGryG15Uaasv3messniIdztsLDL/v14g2IMMHwD/4JSQ1814erIaVsrI
	 m7S15NH2swGo1bc9QYyKAo/TIDSB7E6bFIQFVKxiHccd1K5UO1jPAGwmdU9HSAauHJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVyDQhtd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C1205606A6B2;
	Sun, 20 Dec 2026 02:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVyDQhtd
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 168831F000DC;
	Sun, 20 Dec 2026 02:39:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734377;
	bh=d1UDlLZp6Ex3rXJJ1LnBzs7ifOmaxYHQyKTOJp0mGVo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mVyDQhtdftlICImjduuZZ9GnS9pwaPa9Dxlv6JTYSE5u3afdcLgg7Upl3Iei5fyEC
	 pRj/GbSBjhZhzNgox+HRw6CZQ7asP/kdqVe23MWIcEagVOVVcGpvRQ+XnZ8JODc1s3
	 z58SzIomiDxfLTMTenAbq47w79QyhrIiqpRAOggtiwnrwi1M6hyK8xwzUPYkYc4z6S
	 TyzJXBjBFh0W+7i1eT/Yu1pxCQWYRuG9s/p8hnpvfzWC5KU2PtzU6GR2pQrKyz/Zse
	 yNsIUKbJKE0Sk/cj5zp6t1U8PiO+9Kz0F5DoSHAusoduBRnfzvqrauCQwVM08uWnsB
	 /6xvrRdRe1kzg==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kees Cook <kees@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH v2 24/25] tcg: Add hash and HMAC helpers for TCG algorithm identifiers
Date: Sun, 20 Dec 2026 04:37:47 +0200
Message-ID: <20261220023749.2382873-25-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220023749.2382873-1-jarkko@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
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

From: James Bottomley <James.Bottomley@HansenPartnership.com>

TPM sessions and trusted keys both need to select a hash by its TCG
algorithm identifier. Put the dispatch in linux/tcg_hash.h so users
outside the TPM driver need not link against tpm.ko.

Provide digest sizes and incremental hash and HMAC operations for
SHA-1, SHA-256, SHA-384 and SHA-512 using the crypto library.
Group their library dependencies under TCG_HASH and fail the build
if the helpers are unreachable from the caller.

Link: https://lore.kernel.org/r/405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com
Link: https://lore.kernel.org/r/bdd16bf5cbf9de3eae58be56302f96d8edcb4cf1.camel@HansenPartnership.com
Signed-off-by: James Bottomley <James.Bottomley@HansenPartnership.com>
Co-developed-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 MAINTAINERS              |   1 +
 include/linux/tcg_hash.h | 157 +++++++++++++++++++++++++++++++++++++++
 lib/crypto/Kconfig       |   9 +++
 3 files changed, 167 insertions(+)
 create mode 100644 include/linux/tcg_hash.h

diff --git a/MAINTAINERS b/MAINTAINERS
index acd228dcfb60..f0a130a7472e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28942,6 +28942,7 @@ T:	git git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git
 F:	Documentation/devicetree/bindings/tpm/
 F:	drivers/char/tpm/
 F:	include/linux/tcg.h
+F:	include/linux/tcg_hash.h
 F:	include/linux/tpm*.h
 F:	include/uapi/linux/vtpm_proxy.h
 F:	tools/testing/selftests/tpm2/
diff --git a/include/linux/tcg_hash.h b/include/linux/tcg_hash.h
new file mode 100644
index 000000000000..2d2d657235e9
--- /dev/null
+++ b/include/linux/tcg_hash.h
@@ -0,0 +1,157 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Copyright (C) 2026 James Bottomley <James.Bottomley@HansenPartnership.com>
+ * Copyright (C) 2026 Opinsys Oy
+ */
+
+#ifndef _LINUX_TCG_HASH_H
+#define _LINUX_TCG_HASH_H
+
+#include <crypto/sha1.h>
+#include <crypto/sha2.h>
+#include <linux/tcg.h>
+
+#if !IS_REACHABLE(CONFIG_TCG_HASH)
+#error "Users of <linux/tcg_hash.h> must select TCG_HASH"
+#endif
+
+union tcg_hmac_ctx {
+	struct hmac_sha1_ctx sha1;
+	struct hmac_sha256_ctx sha256;
+	struct hmac_sha384_ctx sha384;
+	struct hmac_sha512_ctx sha512;
+};
+
+union tcg_hash_ctx {
+	struct sha1_ctx sha1;
+	struct sha256_ctx sha256;
+	struct sha384_ctx sha384;
+	struct sha512_ctx sha512;
+};
+
+/* Validate the algorithm before using the hash and HMAC helpers below. */
+static inline unsigned int tcg_hash_digestsize(u16 alg)
+{
+	switch (alg) {
+	case TCG_ALG_SHA1:
+		return SHA1_DIGEST_SIZE;
+	case TCG_ALG_SHA256:
+		return SHA256_DIGEST_SIZE;
+	case TCG_ALG_SHA384:
+		return SHA384_DIGEST_SIZE;
+	case TCG_ALG_SHA512:
+		return SHA512_DIGEST_SIZE;
+	default:
+		return 0;
+	}
+}
+
+static inline void tcg_hmac_init(u16 alg, union tcg_hmac_ctx *ctx, const u8 *key, size_t key_len)
+{
+	switch (alg) {
+	case TCG_ALG_SHA1:
+		hmac_sha1_init_usingrawkey(&ctx->sha1, key, key_len);
+		return;
+	case TCG_ALG_SHA256:
+		hmac_sha256_init_usingrawkey(&ctx->sha256, key, key_len);
+		return;
+	case TCG_ALG_SHA384:
+		hmac_sha384_init_usingrawkey(&ctx->sha384, key, key_len);
+		return;
+	case TCG_ALG_SHA512:
+		hmac_sha512_init_usingrawkey(&ctx->sha512, key, key_len);
+		return;
+	}
+}
+
+static inline void tcg_hmac_update(u16 alg, union tcg_hmac_ctx *ctx, const void *data, size_t len)
+{
+	switch (alg) {
+	case TCG_ALG_SHA1:
+		hmac_sha1_update(&ctx->sha1, data, len);
+		return;
+	case TCG_ALG_SHA256:
+		hmac_sha256_update(&ctx->sha256, data, len);
+		return;
+	case TCG_ALG_SHA384:
+		hmac_sha384_update(&ctx->sha384, data, len);
+		return;
+	case TCG_ALG_SHA512:
+		hmac_sha512_update(&ctx->sha512, data, len);
+		return;
+	}
+}
+
+static inline void tcg_hmac_final(u16 alg, union tcg_hmac_ctx *ctx, u8 *out)
+{
+	switch (alg) {
+	case TCG_ALG_SHA1:
+		hmac_sha1_final(&ctx->sha1, out);
+		return;
+	case TCG_ALG_SHA256:
+		hmac_sha256_final(&ctx->sha256, out);
+		return;
+	case TCG_ALG_SHA384:
+		hmac_sha384_final(&ctx->sha384, out);
+		return;
+	case TCG_ALG_SHA512:
+		hmac_sha512_final(&ctx->sha512, out);
+		return;
+	}
+}
+
+static inline void tcg_hash_init(u16 alg, union tcg_hash_ctx *ctx)
+{
+	switch (alg) {
+	case TCG_ALG_SHA1:
+		sha1_init(&ctx->sha1);
+		return;
+	case TCG_ALG_SHA256:
+		sha256_init(&ctx->sha256);
+		return;
+	case TCG_ALG_SHA384:
+		sha384_init(&ctx->sha384);
+		return;
+	case TCG_ALG_SHA512:
+		sha512_init(&ctx->sha512);
+		return;
+	}
+}
+
+static inline void tcg_hash_update(u16 alg, union tcg_hash_ctx *ctx, const void *data, size_t len)
+{
+	switch (alg) {
+	case TCG_ALG_SHA1:
+		sha1_update(&ctx->sha1, data, len);
+		return;
+	case TCG_ALG_SHA256:
+		sha256_update(&ctx->sha256, data, len);
+		return;
+	case TCG_ALG_SHA384:
+		sha384_update(&ctx->sha384, data, len);
+		return;
+	case TCG_ALG_SHA512:
+		sha512_update(&ctx->sha512, data, len);
+		return;
+	}
+}
+
+static inline void tcg_hash_final(u16 alg, union tcg_hash_ctx *ctx, u8 *out)
+{
+	switch (alg) {
+	case TCG_ALG_SHA1:
+		sha1_final(&ctx->sha1, out);
+		return;
+	case TCG_ALG_SHA256:
+		sha256_final(&ctx->sha256, out);
+		return;
+	case TCG_ALG_SHA384:
+		sha384_final(&ctx->sha384, out);
+		return;
+	case TCG_ALG_SHA512:
+		sha512_final(&ctx->sha512, out);
+		return;
+	}
+}
+
+#endif /* _LINUX_TCG_HASH_H */
diff --git a/lib/crypto/Kconfig b/lib/crypto/Kconfig
index 1a5ca6409756..8187d48fb38e 100644
--- a/lib/crypto/Kconfig
+++ b/lib/crypto/Kconfig
@@ -304,3 +304,12 @@ config CRYPTO_LIB_SM3_ARCH
 	default y if RISCV && 64BIT && TOOLCHAIN_HAS_VECTOR_CRYPTO && \
 		     RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS
 	default y if X86_64
+
+config TCG_HASH
+	tristate
+	select CRYPTO_LIB_SHA1
+	select CRYPTO_LIB_SHA256
+	select CRYPTO_LIB_SHA512
+	help
+	  Select this if you use the hash or HMAC helpers from
+	  <linux/tcg_hash.h>.
-- 
2.47.3

