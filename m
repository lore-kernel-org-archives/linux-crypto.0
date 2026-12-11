Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009339;
	b=mvA43PcySvXflszeRC+AM6LAq3e2SVjlQk3Gm9Hzj2l3N0U/3EdeeCY8cckHjy+zz4rm
	 ulvf+gW3WkMv+T9WjKvRxinu2b45vRujyPA3h1/TQMnS4U3OrQC7/J6xjkEETG+/2HUcn
	 8HMXy30okzY9FVRgQdgZLNklqZGdiuP6A36scc5YeEcFowrX7DeE9AjJw5yrdBkDT18gG
	 L2BcbqajyAiZg6ks6Qdz1Vm1Wca2GLONdRx6rsXFLWi0mT07u5P6JEkQFm0moKvA0HYH7
	 0wkYVOIhgBHZvWw48agdn/lEddbK4lSdUPKGfDtfNTffn6fatLkrHMesHxRG7iTTiCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009339;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jYOzFI3gd/2yEzItiuQRG6hRSfOzkUxadqPZHgcIkYQ=;
	b=PjozhqbetjlJhhPZ+7kzZqos29EEihnMLQp9ew43jASFYC2daKsZd6uBXth8Ad9ACN9/
	 mogqMywm31L7M+eecX8elJ+2VX/u4oMSEoIn+otqyAF8jK90UD3XVZjiUaXD+Demzxmow
	 zHVUawyWytyslg5QpAJyxvRS0A7E6YmKT8YDVamD4EphbWI3A8Bt/5dfPUfMenT96cCCZ
	 bHM8EXCBunL0vRPZP17XB+iEvwHEv9IfMY3cv11pOZAeVbm1oFbit7h8VesiBkeMQl6Hw
	 X1yCylNXlgo3OKe10KHU+qXoWDcsLz1JxMNKVeasoNgoc2cBu63AHelp1coXzD1uJkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgVrFCbQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 251BE606A31A;
	Fri, 11 Dec 2026 17:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgVrFCbQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C563C1F01563;
	Fri, 11 Dec 2026 17:15:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009338;
	bh=jYOzFI3gd/2yEzItiuQRG6hRSfOzkUxadqPZHgcIkYQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YgVrFCbQHC9a+gQcF+QBe7CNrUjJ84lBeNIq+8gB6DCX1o3G8P5Xxg5uxAvLONbz1
	 9sDqxc2Ky9yXqKDwuPHyDAjs0zkC6m9GpN4ZqPgUKSpoR5YPRmwCNKlV0zySgxDcYm
	 +Uyye2x6VFvzqDLDiOZImaDiCJgcueyLIljzoM4up7b3qkveQTePuKLrHg+i2QpvAK
	 hHVga50vlRI2gKfpgAaxfj95Hksd8shOZ7YdO5ffRBypoXKcdeDoSfxVVa137UqBy+
	 Fj//DrRLKjbOUVOp5a1VXca1KJTIccE6TbXBlJLjuK+It7uDstEIxlUOKeODLaUMjX
	 +45T/EPPJfjUQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	=?UTF-8?q?Horia=20Geant=C4=83?= <horia.geanta@nxp.com>,
	Pankaj Gupta <pankaj.gupta@nxp.com>,
	Sahil Malhotra <sahil.malhotra@nxp.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Changwei Zou <changwei.zou@canonical.com>,
	Tudor Ambarus <tudor-dan.ambarus@nxp.com>,
	linux-crypto@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 01/12] crypto: caam - Check sg_nents_for_len() errors in rsa_edesc_alloc()
Date: Fri, 11 Dec 2026 17:14:08 +0000
Message-ID: <20261211171522.144882-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211171522.144882-1-lee@kernel.org>
References: <20261211171522.144882-1-lee@kernel.org>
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

rsa_edesc_alloc() calls sg_nents_for_len() for both source and
destination scatterlists without checking for negative error returns
(-EINVAL).  A negative count is subsequently passed to for_each_sg()
and dma_map_sg(), causing out-of-bounds memory access or DMA errors.

Check src_nents < 0 and dst_nents < 0 and return ERR_PTR() on failure.

Fixes: 8c419778ab57 ("crypto: caam - add support for RSA algorithm")
Closes: https://sashiko.dev/#/bug/linux-e947f182-3e99-495e-964e-2a739858fabc
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/crypto/caam/caampkc.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/crypto/caam/caampkc.c b/drivers/crypto/caam/caampkc.c
index 4f381b5010ab..ac8d4673ac5c 100644
--- a/drivers/crypto/caam/caampkc.c
+++ b/drivers/crypto/caam/caampkc.c
@@ -364,7 +364,12 @@ static struct rsa_edesc *rsa_edesc_alloc(struct akcipher_request *req,
 
 	src_nents = sg_nents_for_len(req_ctx->fixup_src,
 				     req_ctx->fixup_src_len);
+	if (src_nents < 0)
+		return ERR_PTR(src_nents);
+
 	dst_nents = sg_nents_for_len(req->dst, req->dst_len);
+	if (dst_nents < 0)
+		return ERR_PTR(dst_nents);
 
 	req_ctx->bounce_buf = NULL;
 	req_ctx->fixup_dst = req->dst;
-- 
2.56.1.987.g2ec0ab4260-goog

