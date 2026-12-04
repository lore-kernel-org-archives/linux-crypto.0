Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378845;
	b=Svz4ox4NtfP+HaNcqlRChLkkGT+7RM9W1uPzAuVFXg4+qbDaYZTLyTKVYioDJrRlNNPa
	 +0qOye433Vb7QbJj8ENdCkKkrZrimjfsLdQKH5DosNeCyLyBhL4rypHEJWiNK2cST20TY
	 bauE7d1/7WLrHKemZaylzxS0bKiwoNWAbAyVxXvmfuhzyADnFrirM9LO/eV291h7H77y3
	 IyvKD6ysiu1B6TtumXuCv0rSYdJMFybqyOFXQXsxl0JvqJNOcYmwASPj3WXnkvXScZfrd
	 8fM+x37iV0illrLH+PIcbnxFsRtmBvUNo99enfvzQbyumMD+UjLbaMGBiJ8e0JR5fzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378845;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=V+eHeK0ZU/e+IPoYTs/zc77ucM6jGFGChbbM6RtWRwA=;
	b=qUxNAL+ltmFitETCA8XXQyiFAZ8dFqUSCCeMyDKwkopTPin4qTWRIeR5o7s/YjVtSshE
	 DK3Cgnz0wfW/3IStuqXpRizZ/T4neZcy6glARVn5N37Z/MigVCqrO5HdN1lGaFj2+ZRs5
	 aXnxeep0lx73rqltONBF0Rr+wzpItIO+g4OJ+6eKVOMY/xB6Rx0nh/+nLNRSEV8VhOUg3
	 uOT2zb9xtZzvXKY9oqSNzB2b9bxbXWCmIzhQBv8pMNA7lSW6boYIXRANU3TN6Zw7v57QX
	 2H54knDkdK1kthf17qtpSjzPXAtShw/gXAqY6UGMRtsgU1Q2rc+0JTJ1/IOlG9OVYXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jTw20wlh;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE3E606A32C
	for <linux-crypto@vger.kernel.org>; Fri,  4 Dec 2026 10:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EE3E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jTw20wlh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=V+
	eHeK0ZU/e+IPoYTs/zc77ucM6jGFGChbbM6RtWRwA=; b=jTw20wlhSmP+EA/oNp
	VYHm+lCAd48FwRQCLJvWq8s+SAkBhMI6b3HFevX+5xlPF8Hio5HkPQfW+vv6GDWe
	E0dhhHFMjkufTj957/rIXj9HTmABqbIMykA/NQ9sfzWm8UdWH0Hmw7F1rlbVBH5V
	rxespPku8ppTryI1mwBwsKaQQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDH9nuLkBJrGkSEJw--.10209S2;
	Fri, 04 Dec 2026 18:06:05 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: clabbe@baylibre.com,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	heiko@sntech.de,
	zain.wang@rock-chips.com
Cc: linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH] crypto: rockchip - fix algorithm rollback on registration failure
Date: Fri,  4 Dec 2026 18:06:01 +0800
Message-Id: <20261204100601.1674032-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PygvCgDH9nuLkBJrGkSEJw--.10209S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7urW3Kr4kAw4kuw4fXr1kZrb_yoW8Jw4Upr
	9xK3ykAFn8CF47K3yrt3Z3AFyrWF93uF43CrWxG3y3KrnFvryxKrW2vryDZF1YqFyfAFW2
	yrs2yw15uayUAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uoa0QUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7g2mRmsSkI1SXAAA3p

The rollback loop uses i, the index of the failed registration, for
the type check and hash unregistration. Use the loop index k in both
places to clean up the algorithms that were successfully registered.

Found it by self-developed static analysis tool and compile-test passed.

Fixes: bfd927ffa219 ("crypto: rockchip - add hash support for crypto engine in rk3288")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/crypto/rockchip/rk3288_crypto.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/rockchip/rk3288_crypto.c b/drivers/crypto/rockchip/rk3288_crypto.c
index bb23a179c257..b981ae481410 100644
--- a/drivers/crypto/rockchip/rk3288_crypto.c
+++ b/drivers/crypto/rockchip/rk3288_crypto.c
@@ -279,10 +279,10 @@ static int rk_crypto_register(struct rk_crypto_info *crypto_info)
 
 err_cipher_algs:
 	for (k = 0; k < i; k++) {
-		if (rk_cipher_algs[i]->type == CRYPTO_ALG_TYPE_SKCIPHER)
+		if (rk_cipher_algs[k]->type == CRYPTO_ALG_TYPE_SKCIPHER)
 			crypto_engine_unregister_skcipher(&rk_cipher_algs[k]->alg.skcipher);
 		else
-			crypto_engine_unregister_ahash(&rk_cipher_algs[i]->alg.hash);
+			crypto_engine_unregister_ahash(&rk_cipher_algs[k]->alg.hash);
 	}
 	return err;
 }
-- 
2.25.1

