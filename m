Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364344;
	b=Y60m2w0SRm7nuFlyQ10YCoNtdKZfjHxQicUMCFMqXnF/fXy4sY9DJbtHIlOQ62UglKMI
	 dxzX+mwkcrNVck3aN2hISMX8r6ySkoAK4sAnU1P2otfk1SpwYPEYKb5iqsL0Iqt9GcfCU
	 u38i0IlropTy9LlFTxLGIfjNztkvFd3/gAk+GdgBNrFTFb+mqr2bqZMV+zFiOG8mdf6kK
	 ugvRM0q06TnQLa5ssy2XV5nbTHR9p1fHJugvq3FH4sYxwIfWVOKIHeDo4cgrI+NSbRlfg
	 wCwFbae7jDVi9xMfvpm1upNFaoPtQHmPYN/+DhZ96k2h81yJsi9fcu4wBZ3Av5kastQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364344;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Newsgroups;
	bh=EqTAg1SqggMjCAYKzPf8bbXYRQXhvlTxdmQ3eRKNwak=;
	b=Q/dFXfYxmEcPbcwnQoPTPFuTnzlHKtebKRkToLZo85wNzY8MoHiO3g88vsUqTUDCmkNO
	 gC+Gu57BKFwpWQ04oDZO50lwPFACQkLftO5RbZFJkyKLcjV1PToQSRAV0QjajxSk2AQh5
	 McgG33TslCUKrocfP3Cu/ATNfuVEFWsCUKAAor6rk9D3fc/n6FrkBRZobyn3mNr6x3sRf
	 RAvSHaVdDwbnnpnGyjNWUWN3Ajg2t9alrxWRcmMfzXG5PP9InqAqdd1HUsMAI2u3Cy+S3
	 qXFVL+vklOpHyVIWw0/zBq6esAQtw0gRnXAmrGiwHIdT9OIPHUahOUUdcBz0qDb3ujg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=Vw8R+pNK;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F1D2606A322;
	Fri,  4 Dec 2026 06:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F1D2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=Vw8R+pNK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:from:
	content-type:references:reply-to;
	bh=EqTAg1SqggMjCAYKzPf8bbXYRQXhvlTxdmQ3eRKNwak=; b=Vw8R+pNKx+4Zx3sVswkhHwrv36
	SMb8clW/Yzg5qDGPlBNvafPeWoGiG4FIvZExE1gkP+WNEeABSUUBp5jTAwHAFJFD5DFXzshPd6dBT
	9kU5ybJ169dQlIRC9Sz5hTlZN7XKovLIUK33TPOiOQoU6dBb+UXB6VACJI3hAT8TVF/eL4RRh+EAA
	6hsrdYJR6UYlXjktHe2R4IslXwy8oIcKZgUcUVI8//do7lD09jH20XbiBS47cTfQ1ZdcRAUAPMWQl
	ay7NIk9tQ4fkx2gLuARZmfqf8LeKqOaiOp1SyhPyMSLAnlqhrsuSC/A2G3o3jp80FeEkPv815+hMC
	qlQgw87g==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.1 #2 (Debian))
	id 1xZMQO-00000005FBg-0KP9;
	Fri, 04 Dec 2026 14:05:41 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 04 Dec 2026 14:05:40 +0800
Date: Fri, 4 Dec 2026 14:05:40 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: shyckless@gmail.com
Cc: clabbe@baylibre.com, heiko@sntech.de, davem@davemloft.net,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-crypto@vger.kernel.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH] crypto: rockchip - Drop the runtime PM reference on DMA
 mapping errors
Message-ID: <axJYNOru3FostXVK@gondor.apana.org.au>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-rk-crypto-v1-1-8fb89152fac0@gmail.com>
X-Newsgroups: apana.lists.os.linux.cryptoapi,apana.lists.os.linux.kernel

Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org> wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> rk_cipher_run() takes a runtime PM reference with
> pm_runtime_resume_and_get() at the start of every request. The normal
> exit path drops it again at the theend label.
> 
> If dma_map_sg() fails, the function jumps to theend_sgs or theend_iv
> and returns the error without calling pm_runtime_put_autosuspend().
> Each such request leaves one usage count behind, so the device can no
> longer runtime suspend.
> 
> Drop the reference on this error path too.
> 
> Found with a static analysis tool and checked by hand.
> 
> Fixes: 9dcd71c863a6 ("crypto: rockchip - Add support for RK3399")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> Compile tested on arm64 (W=1). I don't have the hardware.
> ---
> drivers/crypto/rockchip/rk3288_crypto_skcipher.c | 1 +
> 1 file changed, 1 insertion(+)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
