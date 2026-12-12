Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048202;
	b=HF5Tm6RJY9wlZw8OYIuj8/Vm0Jp8xnVisvcfHu9xsE07W1BKQ4BQwqPmGPDjCQoB88de
	 6Z2NVgyw7KXE4X+hQ2ul7f2JrRvBGl4hN+kwgdWPWs6ts+8wE++GTJDsIXVfoWubvS/bG
	 a9Q66hi6Q2wY2v4MJLM35/PWst24pPjX2+Xz39BQGj386DavdO9Pa1a/3dQkMFni9cRqW
	 z914klBKUQwBiwAsa+qLERNqRHDAh7Lq3Y7kgD3FUjYHjDPhTLLvXnHtoa7gFv6NOQV6O
	 YFwXQZQ662NK2faVGgyHSr+M3CUkp3CUIFtW9crSldcovCqVe1r7s1VvA8UIZrhY1vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048202;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=9ERTdSuHzONYp7W3kvTrbDaAMwHMIEIS9dtmtM7RR44=;
	b=qvzXeHWMdk3tX1l+5fRJ2/tCMNp5ruUuMrdkkgSyH5CK9n6pcHFE/1s+tUwsLbDdN1/L
	 hvZzMQ9BY5BY9sSQcqyuXiH0iHVHQga99rS/tuVj80zVjBeRoJzmdyqO534dhBHZ1ivtk
	 lS0g+HZ2PXQyr8MGeCUZg0Ja8HBEnGSp7IVjUcBfvmUJoXTljYXK1pLVGbHTNp7u3f545
	 Gzi6ArqkS3WSQusRnhkk2IgIf3epl2aERfmWT8TPlEM/ZsunMyWPlkFpt7F8FWn430eEe
	 m1yqYznWCLyyrVOzhNH+V4EaLaYWKPegTnRz/DF/BmGWdLR9jxM/nUVVFaPxtSio7ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LaFownWf;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A1A606A32D;
	Sat, 12 Dec 2026 04:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37A1A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LaFownWf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=9E
	RTdSuHzONYp7W3kvTrbDaAMwHMIEIS9dtmtM7RR44=; b=LaFownWfyRcraJExyD
	QuoG3FX9vl8dos9XK27EUo3kA0/o0DerZW25ea2FCcFNdrnHNtoCraL/8rTvJ7/s
	AGcSy7xlRdm0icNB5MJIWw59Be6LMJaBhK2EYieYRc6inqg6HZ7ZB2njGilWhz+D
	HpVKrz4w4pC+2tbOilCzPv9zc=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3lwg9xxxr4luDNg--.15698S2;
	Sat, 12 Dec 2026 12:02:06 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Corentin Labbe <clabbe.montjoie@gmail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] crypto: sun8i-ss - clear ipad and opad pointers on setkey error
Date: Sat, 12 Dec 2026 12:02:05 +0800
Message-ID: <20261212040205.44342-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD3lwg9xxxr4luDNg--.15698S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww1UAw43Cw43Cr43Ar1xuFg_yoW8WryxpF
	98Ary5Cr1Yq3WrKFy7tw4fCFy7GFZ8ur1FkrZxA3yfA3ZxX3yvqFW2k3y0gF90yw48Xr43
	tFZrt3WYvF4DA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jACztUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7R7iM2scxz7EOwAA3T

In sun8i_ss_hmac_setkey(), if allocating tfmctx->opad fails or
crypto_ahash_setkey() on the fallback tfm returns an error, the error
path frees tfmctx->ipad (and tfmctx->opad) with kfree_sensitive()
without clearing the pointers in tfmctx.

When the caller subsequently destroys the tfm, sun8i_ss_hash_exit_tfm()
unconditionally calls kfree_sensitive() on tfmctx->ipad and tfmctx->opad
again, causing a double free (confirmed in QEMU with KASAN fault
injection: BUG: KASAN: double-free in sun8i_ss_hash_exit_tfm()).

Clear tfmctx->opad and tfmctx->ipad to NULL after freeing them on the
error paths.

Found by LLM-assisted static analysis and verified in QEMU with KASAN.

Fixes: 801b7d572c0a ("crypto: sun8i-ss - add hmac(sha1)")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/crypto/allwinner/sun8i-ss/sun8i-ss-hash.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/crypto/allwinner/sun8i-ss/sun8i-ss-hash.c b/drivers/crypto/allwinner/sun8i-ss/sun8i-ss-hash.c
index 56ba4ff6d..f1743efe0 100644
--- a/drivers/crypto/allwinner/sun8i-ss/sun8i-ss-hash.c
+++ b/drivers/crypto/allwinner/sun8i-ss/sun8i-ss-hash.c
@@ -87,8 +87,10 @@ int sun8i_ss_hmac_setkey(struct crypto_ahash *ahash, const u8 *key,
 
 	memzero_explicit(tfmctx->key, keylen);
 	kfree_sensitive(tfmctx->opad);
+	tfmctx->opad = NULL;
 err_opad:
 	kfree_sensitive(tfmctx->ipad);
+	tfmctx->ipad = NULL;
 	return ret;
 }
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

