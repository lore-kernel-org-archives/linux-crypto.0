Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009384;
	b=2ygLhIb2IcdlUkStMkzPtxP1I96JCn9LeOX1mR0ZnrMGjJkaavOS/3zH8pJPKYuJLDPq
	 gUekKDfuniKBEyT19DkSFOtYn1mtzEzFqnk4T2Uy0hn+w6MRg2lw6SOHwqhJ715BVosCE
	 3JnMk+U79TzjL0VW7AsGzmdsWPZXVbO/P2MIC2cdObkUk6DiHJ3XPiF9EVVJ1tR//gEys
	 AcL752705a/RD1l+LyisAiuMH5biTvlUUHDrmLsBkK9CpSvM42cYSEscUgT4THHfnO1lV
	 HovJvUr5HHOQ/gZjZPj04XS9pPiFznZgEmpyqaYwWY1C2ZESSwAPMsulELGfY5a8+tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009384;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=aOPRuTmmqEqQQFQkFC+tjEUoIdDRDJq6pfw2fiHNJyM=;
	b=fM1qPDoDhdcDqlN3tdgsTeAoQ8soiRYd0XXU5RhiozeQO4vjJKLkLmX1u3tYkujTs5Xp
	 3B8iwXisnkxo7QhnKCKXlVp30N+su9Dx00tMOB/acjcxKYYP5TAn3FZgQ1PvHX6lsCn6r
	 KPww5+H5P66SWFa0saKUIExMwakMAqVsrVr+n551DAKG4lJ4caUIePG5U7mXfI88UAPle
	 UgKnwh4LP/QXwg+znHM/F0ZUBhWMdu1UEhDdfIaleGnuiXE9yTaGx2Kkh1IQnbtrKUGuX
	 2A1tqtxjJipwIDJRfd6NfAKYmyAFNs0GwztpgbHpn8jU4u6HgF2IcW5dcRM4rJmoguw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSlKhANO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0760606A31A;
	Fri, 11 Dec 2026 17:16:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSlKhANO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E30DE1F01565;
	Fri, 11 Dec 2026 17:16:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009384;
	bh=aOPRuTmmqEqQQFQkFC+tjEUoIdDRDJq6pfw2fiHNJyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PSlKhANO2YoxUWbh2fc6wViXkFqcOHsC5l1aPkbcoGasOxo6qx5lr0WrigRl0uG4o
	 pt9KxPt7WSQezbDj+NxwlpIOwWg0lju3F+RsVKvhYyWLK4QXT/wBjEezcNK1Jwqxl4
	 lRJWx0/7xkJPtFvKmnpdVvF/So9C66br28fjR7nSMULx7D9/HqYSjMoTJPdaZQorCV
	 KD6utV3GtVXd77wEh5oLGBDVbH0WDXXA3z0yM/WbTDsrrhVI0F1KIQGycN7UHndzEz
	 vNQmyA0Ic+62T3eM9jPQBKeQhm5kACk49XbBwL0VmgpxHxUiOCIUrQn2lgnRykqMV9
	 n4vhVKUE2sR2g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Paul Louvel <paul.louvel@bootlin.com>,
	Evgeniy Polyakov <johnpol@2ka.mipt.ru>,
	Kim Phillips <kim.phillips@freescale.com>,
	linux-crypto@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 07/12] crypto: talitos - Include eptr upper bits in unmap_single_talitos_ptr()
Date: Fri, 11 Dec 2026 17:14:14 +0000
Message-ID: <20261211171522.144882-8-lee@kernel.org>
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

to_talitos_ptr() splits a 36-bit DMA address into ptr->ptr and
ptr->eptr on SEC2+ devices, but unmap_single_talitos_ptr() only passes
be32_to_cpu(ptr->ptr) to dma_unmap_single().  On systems with 64-bit
DMA addresses above 4 GiB, this unmaps the wrong DMA address and leaks
IOMMU or SWIOTLB mappings.

Reconstruct the full DMA address using ptr->eptr when !is_sec1 and
dma_addr_t is wider than 32 bits.

Fixes: 81eb024c7e63 ("crypto: talitos - add support for 36 bit addressing")
Closes: https://sashiko.dev/#/bug/linux-fc697335-3f0d-4823-8b99-a6069def8475
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/crypto/talitos.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/talitos.c b/drivers/crypto/talitos.c
index e9af242c7134..570cee5ffbc0 100644
--- a/drivers/crypto/talitos.c
+++ b/drivers/crypto/talitos.c
@@ -130,8 +130,12 @@ static void unmap_single_talitos_ptr(struct device *dev,
 {
 	struct talitos_private *priv = dev_get_drvdata(dev);
 	bool is_sec1 = has_ftr_sec1(priv);
+	dma_addr_t dma_addr = be32_to_cpu(ptr->ptr);
 
-	dma_unmap_single(dev, be32_to_cpu(ptr->ptr),
+	if (!is_sec1 && sizeof(dma_addr_t) > sizeof(u32))
+		dma_addr |= (dma_addr_t)((u64)ptr->eptr << 32);
+
+	dma_unmap_single(dev, dma_addr,
 			 from_talitos_ptr_len(ptr, is_sec1), dir);
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

