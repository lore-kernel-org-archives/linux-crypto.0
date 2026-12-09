Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807412;
	b=4GPWrnBy6z2CDWkBmF2/trc+OmK/U72afIaNP08RPXLEXIGD46RdRxcpzmxPiPHp08TU
	 7w5B+gaJVgjfblyR2fDeNLArknGytkA5ENFDLkCfWUigvqrERzWUmBRjOaoz9HSRz3DXB
	 Ug1pRuhh+k9zynKfEVAdEu11y1WUJZfYoGz9D4ByPcD2PJweOHVYRM6y0gPZWXeSSpJlW
	 BUvHnK2aEu/NTZku077iqFkqa/PdbZtED7gIQqhQPQoz9eq6fLcA/a3NRKSEN6+c8SC2R
	 RffCogLG37rMc+VMkxpr+QlnromtG2yq+RauKZ9ZZIpRp9z4hj7bcLyfnhuln5jIE2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807412;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=zqXoHklNiaCITae5sIU2jffReDGlgVcDKzMHEkLuSS4=;
	b=wghipK926Lodovt6DKM2Hl+LEcPn3KuV5YA/aj+z1HeuSkbor/eF3sgpVCDSP0d/ihyu
	 uBxglGTxgeF22/455Ga2hpX54Vf1SIpBJH2dx5zInOLL9RhHFqW/HtGxMgj+TXJF76jcT
	 B7YiYAYnkr0PhnmtoyHuEb5TCMYK8KuaGCCoujFlmYrRW8xi73d8c4om0bjavgDYEEgWW
	 AOL2VFKWcaAsQIllyUuPRtg+gHXmbZoJDAAAvfBSb2jHx6OxR7T0yrDP8uxGVzXrlveZB
	 bxZ1D1644/4ua5inaOxyiMeJ2VdyX/76QX7ze/8K6ByiaMbaD/gd2aB0hRm4DAGL1Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=S2NFleck;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF26606A32D;
	Wed,  9 Dec 2026 09:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EF26606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=S2NFleck
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=zqXoHklNiaCITae5sIU2jffReDGlgVcDKzMHEkLuSS4=; 
	b=S2NFleckkSZ0p4ZGVgZqcHZpwhVVDH4gzMI45aGEHjzsX9hOuSG+kjgXuP6Q4UG/VfbhdU1G7ao
	Pxu9AbK/Y37SIEwwsdSdL4wA43A/AebJXnVa7Y/tq8ZBQjYFEJk5VRW4h4hSmwAOVQbQr7GsYb0sW
	YeO59847GNW0Cm4ZKdud2gnDVIAEUaV1ASZiCV+6L+9BQmntXW6fGTHc5JCvCnx/9wlkOerbGOCeO
	XyfP9LqcHm/HkqBcfR484ZK4WhpDD3aqfcpbXSata6LfZFPH+2xEMRIziXN3Bt1ov2Z1TRll/xtpl
	QLR6BBq8O5iDg78tOwNt+zhNgxfJi7LbQDUQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.3 #2 (Debian))
	id 1xbDgY-000000077Ke-3w1y;
	Wed, 09 Dec 2026 17:10:03 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Wed, 09 Dec 2026 17:10:02 +0800
Date: Wed, 9 Dec 2026 17:10:02 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: mt4022@columbia.edu
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Mykyta Yatsenko <yatsenko@meta.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>, Thomas Graf <tgraf@suug.ch>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, tz2294@columbia.edu,
	NeilBrown <neilb@ownmail.net>,
	"David S. Miller" <davem@davemloft.net>
Subject: Re: [PATCH bpf v2 2/4] rhashtable: Don't retry trylock_irqsoff
 lookups with IRQs disabled
Message-ID: <axka6jsj0el_pMLF@gondor.apana.org.au>
References: <20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu>
 <20261122-bpf-rhtab-irqs-disabled-v2-2-207aedcc2215@columbia.edu>
 <axjtnx02H2-ZAZ_6@gondor.apana.org.au>
 <axkYSTrGDgppjQvU@gondor.apana.org.au>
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
In-Reply-To: <axkYSTrGDgppjQvU@gondor.apana.org.au>

On Wed, Dec 09, 2026 at 04:58:49PM +0800, Herbert Xu wrote:
>
> Question for Neil:
> 
> Did this stuff actually end up getting used in the kernel? IOW do
> we have a concrete rhashtable user that moves entries from one table
> to another without going through an RCU grace period?

https://lore.kernel.org/all/874lh0t1ls.fsf@notabene.neil.brown.name/

So it looks like it was initially planned for lustre.  Well lustre
still isn't in mainline.  So unless we have an actual user of this
feature, I'd like to remove it.

Any objections?

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
