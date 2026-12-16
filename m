Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454949;
	b=reoSKJwGJh07MVKhghYcS2P4cWi1rq9Ve2ecT0f1F7Iqz0+0B5FKKge8ihvS9YUOVQUi
	 5N095icMoVPCkDkNG08f1/bCdsuOjQ74o7PZrGF6AvRQJMg9jQW5G2lpeq8CLXZZsX8I3
	 4VcrcTqfNTKjEdAVK1upovet7v9AZTHdQw4+3F567NMmY7XtxBCMfNaldaeIio/lgvn4v
	 iaIxfJ+N9+CbZhwGPXLg4inUCXUVragz8YTXSr7XN/mlLG9lgxUi/wcEn31XXBmGUR1gS
	 CnuRC1gfk1cDNx7sDv5h6qMpHM1LT1LXAZyCNM8I/REL/f1NxN7o0TpGIa1D8uwR0gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454949;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0Uf8dRlq9qLBl7uCnDWcaHQZo+k3MT+TUTgHGdfwEuE=;
	b=QGdpr/ZzrVheyYtVAJF+0N1TmSRLe/xsj0CpHaSujwIkSWwrk4TUOxie8gc/fdtdR1Yq
	 wflk5foGIqBxMs1Z1D4SPVdWHi0GbJ8Ub/n9PdQYjZcnRpPWvGf5OK37gpr1oam2Ol2RT
	 pRvHfdR0jIkUC+FXCG/H3MCxJzX0aeYKfXBEnk5SOTSKICr2ROuKi8OeEDI7p8yg9Q5Hm
	 n/POk0R02XtPBIMt5/IjmX8ulUObv/7SZ2L8rv7snVOxKWsNbHP8GG4U8bm7RPozVv1/4
	 Kuc1w1kq0XMZtkV6JeWl+t5RJdC0pO/Cb5XII9L/DqMuATpSfY5rVweELxmnaPQzy5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/6G0APg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B5BB4606A6BE;
	Wed, 16 Dec 2026 21:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/6G0APg
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B31541F00936;
	Wed, 16 Dec 2026 21:02:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454949;
	bh=0Uf8dRlq9qLBl7uCnDWcaHQZo+k3MT+TUTgHGdfwEuE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O/6G0APgmSXKtb4mnHfaz/pdS+wO7aChieEn4yt7tEdEhZAg5yyU0KzvSp1yZfiL/
	 asmnzT61oF6l/L1wpqdqDPnqLaVb8K9lszl0CcpSXzEnFmrF3/ZWaqjGSOXry4ZgFl
	 JyPIESEkq7dAW3zPozuzTRcsK3yQkRAsaiRm7P7E3hYwP10pToFbz5kHQf1mBFYrrO
	 6LXGqpAGW0j5HOJ5rc1fI1IWEDobLWW9PMivwjLNkxy3rTDwKyw6/T2sUc8kUxr05j
	 ayTM6FKTyWV7qutl3hLpO/tYTwWuIgHRYCutV9gOL8j5LcbFwY0/KmMH5s+mqstyu8
	 wkSdHd6GoLIYw==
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
Subject: [PATCH v3 18/37] tcg: Add hash and HMAC helpers for TCG algorithm identifiers
Date: Wed, 16 Dec 2026 23:00:52 +0200
Message-ID: <20261216210111.2704474-19-jarkko@kernel.org>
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
Co-developed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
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

