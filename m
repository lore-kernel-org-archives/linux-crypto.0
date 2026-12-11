Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992162;
	b=xf0MyBCKqAauWB1zI1GOlqp6wsHHphKmeJ2dqjhpPBXtDvJJ5ELFF8mB+oAtszSCa/Vt
	 yYQc+ZGWHjbqiiXcPrK0AwVtJfD6hGkmphQLz9S1HN57PHhQcrej0H699aIetw1PvJmi5
	 1NYiTTKHeKE1qzOfa6LKhGzDXJPzRzI6m81co1/hABP73rVohRrNeUvlBSjJ/GBRmEq0C
	 TqEay2H8sNscCqySkJ1z5p5aCqzgthWggJFEXrbtyQaITvcnG1VC+qXyW4Gl1RH0EC2Lw
	 PxRUz2aSTmfgqPYpZK+HUyGfygQrcbhmyFPQ7hIbgdbbdOpMQ7zEZc4co8KRiCXdIDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992162;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=9NNcAYcddkIdDytbHqUN72wE+LRaGjPYZyZydWlxCx4=;
	b=ZEs2lvStwNfBv4f552ABWNj/OhM4XpgH6tPwLwgd2F4g/FN2FJkiQYt9V27n9xdpce/H
	 Y8qFX4ozZo7rYLICI6j37jxqrabqsm7A2l1JpfBrlpJeZhsXOOswMqvWUSp5JT7QdMrk7
	 Hx3rtUO6iDl+GfdNzJJizl6wXc5JlxpL+mz4PbuXg4dMqQsBVX2CGdeL35YJB1LS5ZQ01
	 KdbC85HDdwe9tnQRAXSwHVWvaqX8qqCxfg3JL7G9VCZyxSzauQ2KaUw1wiRdpnps0Psw5
	 kgpbNZUa5aPwWr2TOUjJxRQx79PDjKPws3q6Ppgq5JHhFAfeE4eQHasfULqEDpDAvzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=hfXqJdYf;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63027606A31D;
	Fri, 11 Dec 2026 12:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63027606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=hfXqJdYf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=9NNcAYcddkIdDytbHqUN72wE+LRaGjPYZyZydWlxCx4=; 
	b=hfXqJdYfTBCXJtBzgNd0SKdJNBk7vJsWmN1eKYIPKF1fs520WCekpLz6eROqvot0JhmjQwdOseS
	5Lwsmh+KOvwX/6D+fHPipy1qxT0y4C+171P0S7vdYNY6LB7/kuXYLjyR4XuzeDdzZ3NdLymHuPlqr
	Zo9BGKLkpAhoEcWaHvLZIwbOQncNI3bsMC1gu65WehRK1/qKgX1l1LwZ/nPuULT7XwQQSDPlzzXZc
	cJuha7VcD+QJgAi1e42yVwg+6crHCdAB/bLcWhah+NmNtN+pw3oQrJHyb5/NGnDjvZeHZntWuR3Ko
	/hchPkHb5OGQpq4Mp7RDQa+KIjxcVuyjFabw==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzkU-0000000836m-45dc;
	Fri, 11 Dec 2026 20:29:20 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:29:18 +0800
Date: Fri, 11 Dec 2026 20:29:18 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, stable@vger.kernel.org,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] crypto: bcm - Reject requests with too many fragments
Message-ID: <axvsnn9qrJKnMKKy@gondor.apana.org.au>
References: <20261205083138.2603704-1-praneethb2002@gmail.com>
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
In-Reply-To: <20261205083138.2603704-1-praneethb2002@gmail.com>

On Sat, Dec 05, 2026 at 12:31:38AM -0800, Praneeth Balasubramanian wrote:
> The skcipher, ahash and aead request handlers count the mailbox
> scatterlist entries in u8 variables. They add the number of entries in the
> request scatterlists to these counts. A request with 255 or more entries
> makes a count wrap. The sg create helpers then allocate a short mailbox
> scatterlist from the wrapped count. spu_msg_sg_add() still adds one entry
> per request entry and writes past the end of the allocation.
> 
> Such requests are easy to make. A large AEAD request with one entry per
> page, or an AF_ALG request built with splice from many small pieces, has
> enough entries.
> 
> Count the fragments in u32 variables and fail requests with -EINVAL when a
> count does not fit the u8 parameter of the sg create helpers.
> spu_aead_rx_sg_create() adds one more entry itself when the GCM or CCM
> response needs a pad buffer, so it also fails when that entry would wrap
> its count. A request with a wrapped count never worked, so no working
> request is rejected.
> 
> This was found by an LLM-based audit that checks code against the rules
> stated in kernel comments.
> 
> Fixes: 9d12ba86f818 ("crypto: brcm - Add Broadcom SPU driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
> ---
> 
> Notes:
>     Changes in v2:
>     - Fixed an off-by-one that Sashiko found. spu_aead_rx_sg_create() adds
>       one entry for the GCM/CCM pad after the caller's check, so a count of
>       255 still wrapped to 0. The helper now checks before it adds the
>       entry.
>     
>     v1: https://lore.kernel.org/all/20261205064109.2526623-1-praneethb2002@gmail.com/
>     
>     This was found by an LLM-based audit, part of research at UCSB SecLab.
>     An LLM turned a kernel comment into a rule, and three LLM votes checked
>     the code against it. The fix and changelog were drafted with GLM-5.3,
>     then checked against the source and partly rewritten with Claude Opus
>     5.5. The v2 changes were made with Claude Opus 5.5 after it checked the
>     Sashiko review against the source. I reviewed the patch and take
>     responsibility for it.
>     
>     Testing: builds without new warnings with W=1 (x86_64 allmodconfig),
>     clang 23. checkpatch.pl is clean. Not runtime-tested, and there is no
>     reproducer. I do not have this hardware.
> 
>  drivers/crypto/bcm/cipher.c | 30 ++++++++++++++++++++++++------
>  1 file changed, 24 insertions(+), 6 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
