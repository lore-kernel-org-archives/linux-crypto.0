Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611518;
	b=o4Z4SOPDpqX+ug9p2KpsoHlI9ax6tVOa6yKz6ZzNsp1BQU3zia3avd6oMUSt/SPSEZqE
	 rFCogVtFPAxNo1zKJEfoYCv3a3LKBnMeZ5xodTxRHPyM7Y0ahAASazD23sMBsVYb6NR2i
	 NgLyWeObovDbbHEPdQd1xk6od/CGGITYKBlKZZyT3c3saPI/p8hIdnN5LIwDE1dqN+Uic
	 lvGguax5TAXTaV57OacV4M+js0GUVf60I91bafb5KUGJlirmsZnGijnfGFBT1Cqvk70Oo
	 gIYh6NrQHxilLk41ZVjjYHS3qf93A9Pg3rpsx6VxML7OODZA3MWicf6+JQLO54/46ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611518;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=4BaNe5rlu8yjSFoZ9pkZjo+zKN+j6cvRWV79aZoM0C4=;
	b=hxO3nkp6QqOoMgYH1XjcdNe5wiEl1rGLdVC6u27Wm7NpWQn+FqxGaA1yqArGi2bTxKya
	 wulCy1wPitAdxfpUpWwLuGiuLDfyLiwRSPQc0sriR9ctumYESJ99peJLbnY0WWqdhvpI4
	 h5xfyH8qrFq1Qziush5U1LuoXJSmlLS67d0ldFfJ5hOegAD3g5mcCYsZAItdAcg6h4yaC
	 hQMHvW0oDeMqMgdXS2+ip2iahvslF3a4HJJrkciDEPARmfGFzbAxe4H4htKmn3sxrA3mo
	 oRCjQYfHBJ1TumlW9BwhjYvH5niUbGGuYhsQn7yoL1rlPnOrol0oVczGP1NahQ/h6Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=UJLlFSxD;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C3C606A324;
	Mon,  7 Dec 2026 02:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15C3C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=UJLlFSxD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=4BaNe5rlu8yjSFoZ9pkZjo+zKN+j6cvRWV79aZoM0C4=; 
	b=UJLlFSxDsbNIroMVLEEcEZyHevzmT8sSrJFot7S9TZgtW24ZqOA9iWsk2UYXgAA0fJEn7+6trBD
	Wt02fykg8eL26hAswNsapgT+isV0nd16gsZL3CQjpNeQVha9DyFT0srpOJIr+A9mghGocgP3Dp8Hi
	9SbE400KEcGaR+EHumJ/5QrA+R6pd/O55iOXHNCh7UMFhbNvkuGwTzTfbMuV7mjcvLhA1wDOhsqSw
	2kRjK7xwA12cTmYjk6xyf+cN31jD1rAoz3p4O3QO/sdA6horHXyGxkWU6iw5VonaBNnG4v2d09Vas
	8p6h6SDLM9TK6T95SlDDDuux758CZeDmVvLw==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.1 #2 (Debian))
	id 1xaOj2-0000000684J-2cMa;
	Mon, 07 Dec 2026 10:45:13 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Mon, 07 Dec 2026 10:45:12 +0800
Date: Mon, 7 Dec 2026 10:45:12 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: aiyengar1990@gmail.com
Cc: Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>,
	Stefan Berger <stefanb@linux.ibm.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jarkko Sakkinen <jarkko@kernel.org>, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Erwin Pawliczek <pawliczekerwin@gmail.com>,
	Laveesh Bansal <laveeshb@laveeshbansal.com>
Subject: Re: [PATCH v2 0/3] crypto: ecc - Fix P-521 public key generation
Message-ID: <axYduLieAeKkV7eR@gondor.apana.org.au>
References: <20261128-ecc-p521-small-scalars-v2-0-0648f492bca4@gmail.com>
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
In-Reply-To: <20261128-ecc-p521-small-scalars-v2-0-0648f492bca4@gmail.com>

On Sat, Nov 28, 2026 at 05:38:27PM +0000, Arun Iyengar via B4 Relay wrote:
> Two P-521 fixes for crypto/ecc.c and a KUnit test. Patch 1 keeps the
> random initial Z from commit cd65eaf17841 below 2^521: with 576 bits,
> every P-521 ecc_make_pub_key() call fails with -EAGAIN. Patch 2 fixes
> the scalar multiplication for scalars below about 2^259.5. Patch 3,
> suggested by Laveesh Bansal, tests P-521 key generation. No in-tree
> caller is affected yet.
> 
> This series was developed with Claude (Anthropic) as a coding assistant:
> it wrote the code and the commit messages. I reviewed it and tested it
> as described in each patch.
> 
> ---
> Changes in v2:
> - Add Tested-by from Laveesh Bansal to patches 1 and 2.
> - Patch 2: note that k = n now runs the ladder on 2n.
> - New patch 3: KUnit test for P-521 key generation.
> - Link to v1: https://patch.msgid.link/20261114-ecc-p521-small-scalars-v1-0-7b114f076b33@gmail.com
> 
> ---
> Arun Iyengar (3):
>       crypto: ecc - Keep the random initial Z below 2^521 on P-521
>       crypto: ecc - Fix P-521 scalar multiplication for small scalars
>       crypto: ecc - Add KUnit test for P-521 public key generation
> 
>  crypto/Kconfig    | 11 +++++++
>  crypto/Makefile   |  1 +
>  crypto/ecc.c      | 31 +++++++++++-------
>  crypto/ecc_test.c | 94 +++++++++++++++++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 125 insertions(+), 12 deletions(-)
> ---
> base-commit: 9fb9278d13dca54ce7ecd3254c7df8839e59f03d
> change-id: 20261114-ecc-p521-small-scalars-601dd880c8bb
> 
> Best regards,
> --  
> Arun Iyengar <aiyengar1990@gmail.com>

All applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
