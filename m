Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009354;
	b=ZuKnVXDxFnmBfiehLohT5fQlZ6VKEfp5r8hQAATVPsf/QXVcf259fPxvhdpAHkDzOnmc
	 SpdsdjKw9dXMe4nYJMUtyYHCJCmdT4A6/a38Xg7MNzD5eLiL1SCEhHrVy7nShuzCB/3fX
	 tv0n4Dp3Vjyicb/LRB54E/YWjgjDicoe5BVcvYlhl5dGqshMKUeNTSr8IbYxjRum00hmU
	 xBPaxxGSG5LBK67hP/4NdV6MjtXHVjGlR9l7tl7Gh6Dh7Lg1HTspxae1iLhzw69YoAO6f
	 pyF3fzXN7xFIuTXGAv0VPK3OBDCiZY+janbW/IzDZfMlgGaSF/K8ze3NY2naDxzDytw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009354;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qmyYTrj4OFgAXzh7drUpW4DFQNHpnRY+itNeNsV+EyI=;
	b=icjU/ZqBeYk7oXzWWVggTDnHzDetaPFQvGqwcnvmNucq7l7boDRAaxQWW+2wjhxa94+c
	 10fdyHDdkq73+o65OauKP9fTPBpkjZ5QvJ7c72mANLwN2BEwu4LJ4gLYjFB2JSdSSjr+0
	 qePbPIGBsOmNpJPBFoc865/Ie6iivfSxp1qSZ/vzaokNmq/1z93odaGOrR6tMYSUjBCmv
	 I+yMkx7wRkQYW0KtOvfmZLdiCG8NZbnUUgLC01acPCZfbnR0lSpe4BjCnTJEXZ+b/88KH
	 ZQ4e9ae3OQKKtQwQuGdAjxf+aN5LfG3ZW5RtqbGh+NfQ1ZqqgCKoJDWkTEs2O+YzcIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAeEIjjW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E2F606A325;
	Fri, 11 Dec 2026 17:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAeEIjjW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22CDC1F01563;
	Fri, 11 Dec 2026 17:15:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009353;
	bh=qmyYTrj4OFgAXzh7drUpW4DFQNHpnRY+itNeNsV+EyI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RAeEIjjWilhG5wWyKZ2Zze4NyinbWFKId09XMgs78cCE2Z00ZhAKDvdY6TlfIBtse
	 hO0M/VIGCKUdZZevcjtqKTE+rtunYHuGqGOuXl3eK/zEyqDTxwuRCUpHlZ0z5gXRem
	 E4ORT1clEN5gXgsWBHu1M61FQFwgaEs6dyVzsL8YC3AGww4c4EPQg3Gyo0yTbuG95A
	 Ffz0siy73nI74i9XTPPtrxFxrfmPCeSX80Wq3EJOCbftQvW4bOWdruLUOM30OIblrT
	 BCS+/pzztLOONOevJ9ZbVGloAYmxwODsPFMn1aqZilzc922YzLPEuLMRYHsFK2f3B3
	 myI321YR3vQPg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Bartosz Golaszewski <brgl@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Thara Gopinath <thara.gopinath@linaro.org>,
	linux-crypto@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 03/12] crypto: qce - Do not free unallocated dst_tbl on CCM decrypt error path
Date: Fri, 11 Dec 2026 17:14:10 +0000
Message-ID: <20261211171522.144882-4-lee@kernel.org>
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

For in-place CCM decryption with zero assoclen,
qce_aead_ccm_prepare_buf() skips allocating rctx->dst_tbl.  While
qce_aead_done() guards sg_free_table(&rctx->dst_tbl) against this case,
the error_free path in qce_aead_async_req_handle() frees rctx->dst_tbl
unconditionally, causing an invalid free of uninitialised table memory.

Guard sg_free_table(&rctx->dst_tbl) on the error_free path to match
qce_aead_done().

Fixes: 9363efb4181c ("crypto: qce - Add support for AEAD algorithms")
Closes: https://sashiko.dev/#/bug/linux-a2188572-e4f9-443a-b09e-edfefb23ca67
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/crypto/qce/aead.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/qce/aead.c b/drivers/crypto/qce/aead.c
index 8ce1a9f3c9d8..a1f84ca25cd3 100644
--- a/drivers/crypto/qce/aead.c
+++ b/drivers/crypto/qce/aead.c
@@ -486,7 +486,7 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 		sg_free_table(&rctx->src_tbl);
 		if (diff_dst)
 			sg_free_table(&rctx->dst_tbl);
-	} else {
+	} else if (!(IS_CCM(rctx->flags) && IS_DECRYPT(rctx->flags) && !diff_dst)) {
 		sg_free_table(&rctx->dst_tbl);
 	}
 	return ret;
-- 
2.56.1.987.g2ec0ab4260-goog

