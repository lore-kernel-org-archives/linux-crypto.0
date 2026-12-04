Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363441;
	b=DgHQUWWx0+OxIP6x5gO5OjtGhTF+Z9EtC98kdq1fUKHJYuETPePrd4WdV4B/UU1FH0lW
	 7G9fiihc3cnNC28LnQoqfjGNUwl95gOgYOU/4lIq2foz21XHP2KVv2c2v1q13z7yP0kTs
	 G1gbmr9oKCeFp8IJh3wWGfvyGaPNDJfgTCgXDbDvurqTKJhtUir0vGPttA6BSGDcFLe8L
	 okWs+kQVLKT6sRPTwnJLO2BHvXNd67TJ2SzG5aDsdTq7ezamKjfcIHxG8v4fXVZ+ZkUBY
	 TWunzw0zvNiq2Z0TgeD8kniyFAJeg9NYtfOYWE8Rjk0Fcy0+KCcZC8EqX2scMy5CF2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363441;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Newsgroups;
	bh=SXnoVdYN0v+Ztcvn3mSk2nQALsZ6kmsyD0IpM+rabhc=;
	b=WasqNJOHAPRlhZ1ojXao/sX2PG6q97UlyqbHzhFcq0R99ZiScUP4XZ4i39i92RSCiQ8M
	 mS67scB32v9usIoLDO8YGI5oDb8smL7tyQTDcndLv8rc8VXbsyx8TI4n5RypacJUWKkHX
	 yyiMQd87ejXtGerNm3Cuvqj9Fw6Y+2X1bRuy5cN7c+iCMkvHxWiFjkPjqlXWapnI8aW6s
	 3B5M3P2TO4e/mRkg8zTu/UXGoiBnCBixU+5QDsVUSi7zWH4Wtn9UyTIZeaJzhs42Ot4sM
	 GSRmDUr1YFs+0XXJHuph+TPJfBM7Q02s3D389WxsAawdXqvKNYNPAp7893P6PzQq1hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=OKerqc+j;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBEB606A336;
	Fri,  4 Dec 2026 05:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBBEB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=OKerqc+j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:from:
	content-type:references:reply-to;
	bh=SXnoVdYN0v+Ztcvn3mSk2nQALsZ6kmsyD0IpM+rabhc=; b=OKerqc+jJZCZtG2DrxqFpQSeL6
	bJboiuAQMzYfvv+9RElkU32pUNrbBbi894KHJfBifQSvBLUbqqiae/aLwpSBvkW3u7YoiU0+QQKLr
	zw1UMPlL8lc+KClOIvV3dfbfKKDCSVB5P6zqKxykz64E32uhZv9Y817dEz5Rj67rzFEEW9Jc5+pdc
	hWbXK3KLHuJ0L2a1Yr+7vy7eRKwIannz5litoVz+MS1HnE4XliAqKEmQbDnxXFcHJYowXL8zOr4kv
	6jhiKg046/AJMls6QueXNgBrzJcyAmHpARVt6ObntHL9pj3ogABkK/fsEwiYD2YFhWTKInkIG0Tuq
	xIeH/gKA==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.1 #2 (Debian))
	id 1xZMBo-00000005EoV-2uxS;
	Fri, 04 Dec 2026 13:50:37 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 04 Dec 2026 13:50:36 +0800
Date: Fri, 4 Dec 2026 13:50:36 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Jack Wallner <jackwallner@gmail.com>
Cc: kees@kernel.org, linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org, davem@davemloft.net,
	schalla@marvell.com, bbhushan2@marvell.com,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH 2/8] crypto: nitrox, octeontx, octeontx2 - Use ALIGN() on
 DMA addresses
Message-ID: <axJUrMZiEb-h_sDA@gondor.apana.org.au>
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
In-Reply-To: <20261129085612.22266-3-jackwallner@gmail.com>
X-Newsgroups: apana.lists.os.linux.cryptoapi,apana.lists.os.linux.kernel

Jack Wallner <jackwallner@gmail.com> wrote:
> PTR_ALIGN() is meant for pointers. nitrox_cmdq_init(),
> copy_ucode_to_dma_mem() and otx2_cpt_alloc_instruction_queues() pass it
> a dma_addr_t. That compiles because PTR_ALIGN() casts its argument to
> unsigned long and back.
> 
> A later patch in this series makes PTR_ALIGN() do pointer arithmetic on
> its argument so that the compiler can keep track of the object size,
> and documents that the argument has to be a pointer. Use ALIGN() for
> these addresses, which works in the type of its argument.
> 
> No functional change: all three drivers depend on 64BIT, where both
> macros give the same value.
> 
> Compile tested only.
> 
> The change and this changelog were written by an AI coding assistant
> (Claude, run in Claude Code) at my direction. See the cover letter for
> how it was used and tested.
> 
> Signed-off-by: Jack Wallner <jackwallner@gmail.com>
> ---
> drivers/crypto/cavium/nitrox/nitrox_lib.c         | 2 +-
> drivers/crypto/marvell/octeontx/otx_cptpf_ucode.c | 2 +-
> drivers/crypto/marvell/octeontx2/otx2_cptlf.h     | 3 +--
> 3 files changed, 3 insertions(+), 4 deletions(-)

Acked-by: Herbert Xu <herbert@gondor.apana.org.au>
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
