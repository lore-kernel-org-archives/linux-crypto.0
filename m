Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818089;
	b=GPph9SgJIFv8nmp5apgsK1OWnTGxY4OEmkL+WTy4rfhJ3A+ZrhAerxBwQr02LqcR9uSj
	 ngAVo1/JOUZZmC1F83WucNNpHVEWQdWnQD7i5le+gAGj2mCSTstuiUCMBShR/OTGPs6PR
	 h685lYVDTKDVCL80vWgs3QJ1KFdnSAl+yDNcurWrcAD/Y86YhAGUKiPcHWVb9UnZg/Ri9
	 +uGU70NEZYveTiBV8N/Zamlo+nzGFN4xjsGeLtE98AldZEOZyFX/bacE+xqMivYMr4Ul/
	 kO9vnXwpPvpfESaCAQkc4xN9mvibWH36aJJWeE1d66DC1B7/ZobgxG7uarGcUHhJt5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818089;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=6abbRqbIEgPZMknkO6fZyevZ83QsMZwiG7OjQNAAYd8=;
	b=ozpJlZNfhnPhsqcssvY3bc0yKJ7eDQensBXELpj5a4Bh9DvPtoc8Hi/Bo/sVuYQSZnZl
	 +UmLpQF4PpUOZUbYg01xbhHgbSnrKTeuoYaGI14sQTACVdEMNSDoEiggPyJ0LPjGK+vWr
	 0JS6d7w4UdAoF/3W7cJyGZTgIFRm2DtBpK6SVNMGDywLj0Rh0xyOWdpQ6fcxFcYt9nwvs
	 AAIslxitZ9Gml5T/RscZux0DrzvSrNu9ACAtsqIR3tihKZ291evW4cgHqwQWwFyakhEQu
	 OSfM35BpetUtL5+cK3g9d1Yvsrqw/XyLJs6zVHo1kFmsBAEtY2g5nSx8hOhlOM9DuVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=pzIR8OrZ;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595AD606A31A;
	Mon, 21 Dec 2026 01:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 595AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=pzIR8OrZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=6abbRqbIEgPZMknkO6fZyevZ83QsMZwiG7OjQNAAYd8=; 
	b=pzIR8OrZpGAT3CWlTxme/AxmF6tMYLfmzVRNhUHkKdUDo05bxHrXIUA+ozeoKlLRURKemBgTDpe
	+QB0tVtInN+0HZxqZ0R1YQBpdkjgtgZ70gfkl7e7ykYYmxetDeBhP0QJ8dnDAY91rgra418GMLZIR
	QVMI9t9Dk2d+Bc7ZAYDLTMPgzBv5AzdQv/1h7Womj95sc4S/38lCdjaIbkhgRbNPl8XRm3GVSNkDZ
	VQv5bga56AVZdHq7RFt+e+t9lKpT64hBBeK5/brwEO7pEaceCNpEX4JY6udWxahRLlRLMe20K+Wjh
	oOgCkFxbiIAtZISP2V5sWtkFrrh9TTavP0pA==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xfSbq-0000000BaML-2E1t;
	Mon, 21 Dec 2026 09:54:43 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Mon, 21 Dec 2026 09:54:42 +0800
Date: Mon, 21 Dec 2026 09:54:42 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Jingbo Fan <fanjingbo1@gmail.com>
Cc: Thomas Graf <tgraf@suug.ch>, Andrew Morton <akpm@linux-foundation.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	linux-crypto@vger.kernel.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rhashtable: Serialize table publication with walker
 registration
Message-ID: <ayiG4nNKIp_tp8yn@gondor.apana.org.au>
References: <20261218023826.81764-1-fanjingbo1@gmail.com>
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
In-Reply-To: <20261218023826.81764-1-fanjingbo1@gmail.com>

On Fri, Dec 18, 2026 at 10:38:26AM +0800, Jingbo Fan wrote:
> KCSAN reported a data race between rhashtable_walk_enter() and
> rht_deferred_worker() while dumping an nf_tables set during a resize:
> 
>   BUG: KCSAN: data-race in rhashtable_walk_enter / rht_deferred_worker
>   write (marked) to 0xffff888006df14f0 of 8 bytes by task 11 on cpu 0:
>    rht_deferred_worker+0x1289/0x1860
>   read to 0xffff888006df14f0 of 8 bytes by task 64 on cpu 3:
>    rhashtable_walk_enter+0xa7/0x1b0
>    nft_rhash_walk+0x152/0x630
>    nf_tables_dump_set+0x7fe/0xbe0
> 
> rhashtable_walk_enter() reads ht->tbl using rcu_dereference_protected()
> under ht->lock and adds the walker to the selected table's walker list.

Please explain exactly why this is a problem instead of blindly
repeating what KCSAN says.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
