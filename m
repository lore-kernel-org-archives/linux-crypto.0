Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509508;
	b=rmv3jKJNWIZeOam6mGlDfNUO0/T5SLR1EeY0sT50d1axqGgKCzfKQBusj7AiBYuW3fTs
	 5JaBwpPSNFsUjLaPeyP0yknwmSli1NReU0MvzYSwsIkvA6tjTj2e/UruFAPgIwzVyGWBq
	 LlFk3j8XSpnL9CbDleDi014jkShp4v4//b5O9oyJOHISx+aAPbFoNFfMnMJJSOObViGxN
	 qcQ5vOhVaGPocJcT455bL86BYEvJVhtliM46SLmyxxVYuci6P3WQx7N1Eds0YIK3cUPhc
	 tadVZQh3j8ItgOgg7POeITqGKBzdyLBe9n3D5jrIBL/x1lNvSvxXqldYQDS6+tKZf0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509508;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=IHR0LISTBfwBX+x8+F8Fmn26Q/4kUHDf7fnurQledTg=;
	b=MselLUnnztUv4hrH4aFYQRngfSOrv0zckcmbMFChjRnpXcqskYGlcWU9zo/ZYkEwoxTe
	 f0acqeNLa5Y78wLAb3L/RQayTnucC5IsFORtmZsBbn+I+Ns/N9vU1xKtbWp6R6LS+IE6q
	 gO1zD6d5vG/Lfvpl1EYIGd+rqSsn8FYTCJrMYLbaPSft8aXKz6MOmEevYOJXIzNFtwXFf
	 wRMsc4wdaAB1W6rlrnOPVRB3lJWwCjQouGqfe9clh+ClAwwkFyZKcGhR63R5EboE/fhnm
	 fd4TJPLTkyxYsbadJcUV+BhZn0INjp8iad0Utd2OZkZltFBKI4B6jv40YOXumdsSelg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=qK3nojOn;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C0A606A31D;
	Thu, 17 Dec 2026 12:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46C0A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=qK3nojOn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=IHR0LISTBfwBX+x8+F8Fmn26Q/4kUHDf7fnurQledTg=; 
	b=qK3nojOnxzenszO96Zr9I+Vw7j4GqcQT9UGqe1LhgJTfrTRvM2ir3Hot7nWsPhCd6IT0C8wmfVa
	INljWGmFVpjsL8T5z4PXT4V2bELXFcsAolWwnwHDEy6zpgG7Tqy1BSfxXaWmY7mLmCBPabuSchXgH
	wdeDSOi0ENhM68wvzlEwcLwDi7gQVUTGnfWfx6MPhNTonR3pJdtdZ254yUnMl7005UZdZUmkRbSrO
	xzcTKZkX3lNQNbeU+Vjo4rMkm8SADsyapT8CSfP9OLrl343TdiMfxq3j0cqabkgwKlu98fmeRQwdc
	7haropohK0S8z0q/cRu5x14F+VcAOnWUhhDQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeAKh-0000000AK18-0ZEG;
	Thu, 17 Dec 2026 20:11:40 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 20:11:39 +0800
Date: Thu, 17 Dec 2026 20:11:39 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Jean-Michel Hautbois <jmhautbois@baylibre.com>
Cc: Gonglei <arei.gonglei@huawei.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	lei he <helei.sig11@bytedance.com>,
	zhenwei pi <pizhenwei@bytedance.com>,
	virtualization@lists.linux.dev, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] crypto: virtio - restore the IV of a request the
 virtqueue refused
Message-ID: <ayPRe1DzS0ilKhrb@gondor.apana.org.au>
References: <20261209163359.601162-2-jmhautbois@baylibre.com>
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
In-Reply-To: <20261209163359.601162-2-jmhautbois@baylibre.com>

On Wed, Dec 09, 2026 at 05:34:00PM +0100, Jean-Michel Hautbois wrote:
> __virtio_crypto_skcipher_do_req() replaces req->iv with the output IV of
> a decryption, its last ciphertext block, before queueing the request.
> When the virtqueue is full, crypto_engine retries the request (-ENOSPC),
> and the retry decrypts the first block with that wrong IV.
> 
> Restore the input IV when the request is not queued. Updating req->iv
> only once queued would race with the device on an in-place request.
> 
> With a virtio-crypto device throttled by QEMU, 4432 to 6522 of 8192
> concurrent cbc(aes) decryptions came out wrong, none with this patch.
> 
> Fixes: 4e0d352af04c ("virtio-crypto: enable retry for virtio-crypto-dev")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
> ---
>  drivers/crypto/virtio/virtio_crypto_skcipher_algs.c | 2 ++
>  1 file changed, 2 insertions(+)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
