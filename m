Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611537;
	b=OBN5fI1aAnUpFvN+D2CSJKJ6sSN69qZojDQEiH6O+oDUADYNiPXhYRxT0c3mMkDGJzos
	 tYZtpF6DKbjUN7PwYJydPUhVgrsnu9GoKOHim2TSm+uQ3aPrJKqk7PCPJXt34G6GAz+Sw
	 s9Xl7InZVzO3XJrzCA2EhLf2IO3j6KzKbCcl2SJGYicx20e6xLbQTmdC5sw8aBtjB5zDJ
	 fLr5X8ihWTE/f7sh5+oFIcRgIM/x+RGdqU1AgN/xtqYOvDLp1NeyyrsYX4WXbhXUCH3lR
	 GKTKbjkR6euK8NnwFmkrtj4RBU5KxG9VWR62sbH2GwwbFWFvkWF7gjIh2DhXpY0bsmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611537;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=XrwL2dN7Jgb2mxpTBGtCUoW/2mD0MU+xymohzjpUKYQ=;
	b=uxoYVnrGGptEvnr5+eR9vX6sBlhgAWm79gnnu4rxebmjrZjVRWSE6/VYAN0rdDDseKgk
	 0qA+fV5VCAULC7bJJAjNKrhhHtQVVMvYxdRF8Q9xV18TWo1Wtep3YAC1ACaIytXVtm/0p
	 GOHVYjl1U9Z/UDxT2X6vnTCjDcVOSuFdtw3CTdux92uKaLIsnYbV/hUCLk0f/1vpwz/W0
	 DfP7v/Xa3IntCeeGl4L2qG7+6gjvTGnudzzqb0FSzygnldozeGDbq+B0WuRlFNL9pbucb
	 5YALWEfnXDHyiov5y0b2VQKGzUCZevyLI5qy5/a1TDbpX1Tk/4/u/wSvN6fPYLXp0pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=QuruYAZN;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568A5606A322;
	Mon,  7 Dec 2026 02:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 568A5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=QuruYAZN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=XrwL2dN7Jgb2mxpTBGtCUoW/2mD0MU+xymohzjpUKYQ=; 
	b=QuruYAZNPFhegpKwNYpXQA0DpYJJAvQt0KODo3IU8CwZ29YQHDax9xS8r0y9eRj9XAD8qIlpR0a
	Z1m7nHt7b8M6B1GnS+t7fzcCE/cviwcKBqdOV3p3ZqEb9qzWtNqtsMYq3llwxWIoPfi3C3jduRoa9
	JwVOeLZEIWcSH+WOji98QocCu45OaoeB23bb6Jd79b1sYkoRSYSd/ud8s7KArQvcxeVddGj54p8qZ
	cwvyWJRjALj7pGnVdYWMYgiQAZYn+1K1f3mkrmDvW27cJOgei7qI+FBn1odRhDmUYwdLXwJrkbroF
	JVW7entTc43QVRA4K0NeXnUO3am5E0Mi/34w==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.1 #2 (Debian))
	id 1xaOjK-0000000684s-199P;
	Mon, 07 Dec 2026 10:45:31 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Mon, 07 Dec 2026 10:45:30 +0800
Date: Mon, 7 Dec 2026 10:45:30 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Timur Kussainov <kusainov.timur@gmail.com>
Cc: Corentin Labbe <clabbe@baylibre.com>,
	"David S . Miller" <davem@davemloft.net>,
	Heiko Stuebner <heiko@sntech.de>, linux-crypto@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] crypto: rockchip - fix hash timeouts and debugfs leak
Message-ID: <axYdyhmNP7ZkNKso@gondor.apana.org.au>
References: <20261128204745.1044083-1-kusainov.timur@gmail.com>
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
In-Reply-To: <20261128204745.1044083-1-kusainov.timur@gmail.com>

On Sat, Nov 28, 2026 at 03:47:43PM -0500, Timur Kussainov wrote:
> On RK3288 (tested on an ASUS Tinker Board) all hardware hashes of the
> rockchip crypto driver currently fail with "HASH idle timeout" and the
> rk-md5/rk-sha1/rk-sha256 self-tests fail. Patch 1 fixes the inverted
> completion poll that causes this.
> 
> Patch 2 fixes a debugfs directory leak with
> CONFIG_CRYPTO_DEV_ROCKCHIP_DEBUG=n, which leads to an oops when the
> stale stats file is read after the module is removed (found while
> testing patch 1 by reloading the module).
> 
> Timur Kussainov (2):
>   crypto: rockchip - fix inverted hash completion poll
>   crypto: rockchip - fix debugfs leak when stats are disabled
> 
>  drivers/crypto/rockchip/rk3288_crypto.c       | 19 +++++++------------
>  drivers/crypto/rockchip/rk3288_crypto_ahash.c |  2 +-
>  2 files changed, 8 insertions(+), 13 deletions(-)
> 
> -- 
> 2.47.3

All applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
