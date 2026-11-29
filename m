Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982662;
	b=iTQWaPbkzsIlHb3wAnqKNgVQe/ttsiJd9M32yiIwhu+1mYaG10RlHSHWwWdit3hwnl1a
	 Ro6YNKkJ06aQ1lNbZpnvADbbr3/bPvKY2V2ZJSbCEL9XRGvThq6F/7+cWXvlP0iME2OB7
	 oKsmz0QHEgUbReFVr+C72Sb/QByRem1goudvXprAMwiCpJcjP+V114tVJ2CoXAOHOd/rX
	 Q5L5YOzN4/MlrAmukGse2DT8TYDhcyFglREHdlb4dKwMJlTjRIi6/sB3leZugTVq+C4FT
	 Xb5ykuV3CM27NF4I4SU/pK0kisAXkGKpDL28qNCkyzBZbSlmfcSfJEo+RqXpdCPUWkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982662;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hcwYCKqq6v618zHJ1m/tYDEJOZfaPFxjIvpLOgV/BBE=;
	b=CANWrBSVo/rxiA7IS7Wdxcjjx3V/9LhX2eNcUN8bkh/vRjarOsExVQsArutARMZ4LdHO
	 JloU3p/f2c4boKJ4eM28pYeDZGKyjHo6PESkvtLLjs7NycjK9mRU8tEr/pEDXXzm8jxW4
	 oIdvPZxGy5oQFsyG9V4AWUK+Ntgj4OkNcBzu9AKOERal7txTiB6ZOhjUM3yXCOPNh2728
	 HdOmlSs5F/5ZO0kNxERK39sPf0+BYR2r+Wm9cA5RuUkkyQ6UTqcpEvemlOvid01aiSxLq
	 c2bQZ+0xgPQURYzAti14y+9jZk6pn0gaBijD9j0XgmCt33YUm4nt93WRl/xCtAwzfFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9SkvCmi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E88BF606A325;
	Sun, 29 Nov 2026 20:04:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9SkvCmi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8254C1F0089B;
	Sun, 29 Nov 2026 20:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795982661;
	bh=hcwYCKqq6v618zHJ1m/tYDEJOZfaPFxjIvpLOgV/BBE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C9SkvCmiogPgJ84TDj81s5yRzxFkuKO3NQnwGY1wDxJk8rOjG9WqLXosXr2Cuqt4Y
	 jgfZMiJWxlkx//Z3MlXk3oaIFXOfYxpxv0w89qGGVz1HbRJdlWvF6VYGexxJi0ban2
	 1aIzcsOfFMhsi8mSYwzWKwKl4YFf9BIz4FP49mVfr0oZtimmmkmSKrHO4wPNBjlum/
	 rIXOurZgubdSpYv0Jv3YksUUCj0lW9B+cEYmg0CZBVq3204B1wjYg0LUulYqPN1BQP
	 mOhePMiZFF6PUOqchaa6vKa5rqmM7uh9zLhQAYty+1gQloUzxSTJOU3H8sW/P3aZ03
	 FX2nUslNIFzCA==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	x86@kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>,
	Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 01/11] crypto: aes - Flush dcache in CBC-CTS and XTS linear fast paths
Date: Sun, 29 Nov 2026 12:02:35 -0800
Message-ID: <20261129200245.146503-2-ebiggers@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129200245.146503-1-ebiggers@kernel.org>
References: <20261129200245.146503-1-ebiggers@kernel.org>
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

The linear fast paths in crypto_aes_cbc_cts_{en,de}crypt() and
crypto_aes_xts_{en,de}crypt() write directly to sg_virt(req->dst)
without going through scatterwalk_done_dst(), so they fail to flush the
dcache on architectures where ARCH_IMPLEMENTS_FLUSH_DCACHE_PAGE is true.

Add a small __always_inline helper sg_flush_dcache() and call it from
those fast paths.  When !ARCH_IMPLEMENTS_FLUSH_DCACHE_PAGE, the helper
compiles out completely.

Fixes: 20df21a482aa ("crypto: aes - Add CBC and CBC-CTS support using library")
Fixes: 94efa0c9fb36 ("crypto: aes - Add XTS support using library")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 crypto/aes.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/crypto/aes.c b/crypto/aes.c
index a2db6351feefa..c4541f5bc6e32 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -240,6 +240,19 @@ skcipher_request_is_linear_lowmem(const struct skcipher_request *req)
 	       req->src->length >= req->cryptlen;
 }
 
+/*
+ * Flush the dcache for a linear region [off, off + len) within a single
+ * scatterlist element @sg.  This must be called after writing directly to
+ * sg_virt(sg) without going through scatterwalk_done_dst().
+ */
+static __always_inline void sg_flush_dcache(struct scatterlist *sg,
+					    unsigned int off, unsigned int len)
+{
+	if (ARCH_IMPLEMENTS_FLUSH_DCACHE_PAGE)
+		__scatterwalk_flush_dcache_pages(sg_page(sg), sg->offset + off,
+						 len);
+}
+
 /*
  * Call crypt_func() (a function that operates on simple virtual addresses) zero
  * or more times to en/decrypt 'cryptlen' bytes of data from the source
@@ -462,6 +475,7 @@ crypto_aes_cbc_cts_encrypt(struct skcipher_request *req)
 		/* Fast path */
 		aes_cbc_cts_encrypt(sg_virt(req->dst), sg_virt(req->src),
 				    req->cryptlen, req->iv, key);
+		sg_flush_dcache(req->dst, 0, req->cryptlen);
 		return 0;
 	}
 	return crypto_aes_cbc_cts_crypt_nonlinear(req, /* enc= */ true);
@@ -479,6 +493,7 @@ crypto_aes_cbc_cts_decrypt(struct skcipher_request *req)
 		/* Fast path */
 		aes_cbc_cts_decrypt(sg_virt(req->dst), sg_virt(req->src),
 				    req->cryptlen, req->iv, key);
+		sg_flush_dcache(req->dst, 0, req->cryptlen);
 		return 0;
 	}
 	return crypto_aes_cbc_cts_crypt_nonlinear(req, /* enc= */ false);
@@ -584,6 +599,7 @@ static __maybe_unused int crypto_aes_xts_encrypt(struct skcipher_request *req)
 		/* Fast path */
 		aes_xts_encrypt(sg_virt(req->dst), sg_virt(req->src),
 				req->cryptlen, req->iv, key, /* cont= */ false);
+		sg_flush_dcache(req->dst, 0, req->cryptlen);
 		return 0;
 	}
 	return crypto_aes_xts_crypt_nonlinear(req, /* enc= */ true);
@@ -600,6 +616,7 @@ static __maybe_unused int crypto_aes_xts_decrypt(struct skcipher_request *req)
 		/* Fast path */
 		aes_xts_decrypt(sg_virt(req->dst), sg_virt(req->src),
 				req->cryptlen, req->iv, key, /* cont= */ false);
+		sg_flush_dcache(req->dst, 0, req->cryptlen);
 		return 0;
 	}
 	return crypto_aes_xts_crypt_nonlinear(req, /* enc= */ false);
-- 
2.56.1

