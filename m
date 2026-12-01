Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141094;
	b=Qy9BmlqQBkrtUYLi/idOVJ8sXLrkB+no/xh5pgGACOseEnre1EfIKX7eraN/tI5zKzqu
	 42vF3WX4LxBbqtcWP4/giaKszPsH1O5iRIKY18+CcCjFalzPjs3gvt2LVo/Nz3jdfvnPO
	 NvXABoSZYsg9GQQ/+PxT821lDT02syRreg5BEC1Jl9qZZOYj66cq+I5yO7XVLxEA5/1mU
	 5Znzr44dOG0NwpXoBPEWPt0CHPJmfQqArWfmnvm2E9AKvNUJSItOv+r/r7roHn8eQysJr
	 /S6QVov4Dy4ZXT8tztG4rb8VWWTidRUEr+5qnOMA45Ny/l+t6P1FjGGmvDvK/u4AEPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141094;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Vcr9RztPsPt95DymH1EJ3dZFncP6Ud50beyau5RRf8M=;
	b=v+lS2VMELU9JEv6q/KRStMR3Hi377WJYfuYu+S8ET/PK+Gg0oF4g5Y+ole23t/C+F/e4
	 I25R3bHsqU11+wyaQyXF2qPvvtCureJjV5k5bloN9bbLY3Ehkd1DL/1zpVa2pvlOSIRll
	 zN5SA4cWlH96Cs0VylcRU5at3LUd/e22PaUjkgIODuNIaHWinpcUgi9YnQwl12tEmW/3H
	 PhsxocDPfkygyYaClnnofFQIxFOZtmO7iWonBsXVNlGk+7bq6ZLxpIAcqzbV4w+fHlahE
	 kanUbYos9v6k0H32tbnuJ3DD1yOdd/MM01+d9Mk84/OUahONJASyozsGtmTtQrXbp1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3r3aWkLR;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C33606A31A
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 16:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97C33606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3r3aWkLR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=Vcr9RztPsPt95DymH1EJ3dZFncP6Ud50beyau5RRf8M=; b=3r3aWkLR4Wt86jCRhscIpf4WWa
	/rBRv4IZ0R0YkHBLPVXo6wIr8ShjVGss6GrnrDIImx9vBkE9Q4YMsdb8Wi/d5KeP9GbbvAHD9jhKv
	wTevGtOKcFg3S+l8/Wi4EVo3fB/elmL2oWVIftbOtb23RATaCIEbKLOwz9g+QOgrQ6993nLgA5SlZ
	8buBwHQfBCo7CI4Zva9fK9JHDcYn0jSWvsScfcrpjCxt2auAowYoYPYf+PM0YH6quOceK7Og8a28F
	19LL0nm9Nrk3/Yg2CEn/GF9tKyhT1U4rnVaVqs+YBdLLgN8GZjMuud7FAi/1I1vy3idMu4YmN/zKo
	GBGoLL2g==;
Received: from [38.23.173.23] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQLc-00000008eZK-0PdS;
	Tue, 01 Dec 2026 16:04:52 +0000
Date: Tue, 1 Dec 2026 11:04:45 -0500
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Linux Crypto Mailing List <linux-crypto@vger.kernel.org>, 
	Chris Mason <mason@kernel.org>, David Hildenbrand <david@kernel.org>
Subject: Re: [REPOST PATCH] rhashtable: fix vmalloc() deadlock in atomic
 rehash
Message-ID: <7eor57dtxnuj7gb23aj26wc4igckzww76cjxjc3ltp7evt56je@n7ytnpknwjgv>
References: <aw6MoRjvCFaY4kc2@gondor.apana.org.au>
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
In-Reply-To: <aw6MoRjvCFaY4kc2@gondor.apana.org.au>


+Cc David

I think David is tracking this fix so I'm adding him to the Cc list.

Thanks Herbert for resending this patch to the crypto list.  I guess it
will go through the crypto branch?

Regards,
Liam

On 26/12/01 05:00PM, Herbert Xu wrote:
> From: Chris Mason <mason@kernel.org>
> 
> An unprivileged user can deadlock two CPUs by filling the forwarding
> database (FDB) of a bridge in their own network namespace. A peer that
> floods a bridge port with frames from new source addresses can fill the
> FDB too. The flood alone was never seen to cause a deadlock. Together
> with local tasks that call vmalloc() in a loop on the CPU that receives
> the frames, it can deadlock that CPU. Other CPUs that call vmalloc() or
> vfree() after that can hang too.
> 
> The FDB holds the MAC addresses that the bridge knows. It is an
> rhashtable, a hash table that grows as it fills.
> 
> An rhashtable normally grows from a worker. If an insert finds the table
> too full before the worker has run, rhashtable_insert_rehash() allocates
> the larger table immediately, with GFP_ATOMIC, in the context of the
> insert. bucket_table_alloc() uses kvmalloc() for that.
> 
> kvmalloc() tries kmalloc() first. Since v6.19, if kmalloc() fails, it
> falls back to vmalloc() for non-blocking GFP flags too, and kmalloc()
> always fails above KMALLOC_MAX_SIZE.
> 
> vmalloc() and vfree() take their spinlocks with bottom halves enabled.
> Such a lock must not be taken in a softirq, or while holding a lock that
> a softirq takes. In the bridge, an insert that falls back to vmalloc()
> breaks the second rule: the bridge inserts into its FDB under
> br->hash_lock, and its receive softirq takes br->hash_lock as well.
> 
> Below, one CPU adds an FDB entry for an RTM_NEWNEIGH netlink request,
> while another CPU is inside vmalloc() or vfree():
> 
>     RTM_NEWNEIGH                      vmalloc() or vfree()
>     ============                      ====================
>     spin_lock_bh(&br->hash_lock)
>                                       spin_lock(&vn->busy.lock)
>     rhashtable_insert_rehash()
>       kvmalloc(GFP_ATOMIC)
>         vmalloc()
>           spin_lock(&vn->busy.lock)
>             waits for the other CPU
>                                       softirq: a frame for the bridge
>                                         spin_lock(&br->hash_lock)
>                                           waits for RTM_NEWNEIGH
> 
> The receive softirq also inserts into the FDB itself: on a learning
> port, br_fdb_update() adds the source address of a frame if the FDB does
> not have it yet. If that insert falls back to vmalloc(), it breaks the
> first rule. The CPU then deadlocks with itself if the softirq has
> interrupted a task that holds the same vmalloc lock.
> 
> Reproduced on x86-64 under emulation, with three things going on at the
> same time:
> 
> - RTM_NEWNEIGH requests filled an FDB past 262,144 entries, where the
>   next table is too large for kmalloc() on x86-64.
> - Frames arrived on a veth port.
> - Tasks called vmalloc() in a loop.
> 
> Two CPUs ended up spinning on each other's lock.
> 
> The softirq path was reproduced too, on x86-64 under emulation and with
> RPS set by root. Repeated floods of 280,000 source addresses on a veth
> port, while tasks called vmalloc() in a loop on the CPU that received
> the frames, ended in a soft lockup in alloc_vmap_area() in 6 of 6 boots.
> Without these tasks, on a kernel with no debug options, none of 33
> floods reached vmalloc().
> 
> Fix this by calling kmalloc() instead of kvmalloc() in
> bucket_table_alloc() if the GFP flags do not allow blocking.
> 
> Known gaps:
> - By code inspection, bpf_iter_tcp_realloc_batch() and the dm-bufio
>   clients that set no_sleep also call a non-blocking vmalloc() under
>   spin_lock_bh(), and can still deadlock in the same way. The later
>   commit "mm/vmalloc: fix deadlock in softirq and BH-off callers" fixes
>   them.
> - If kmalloc() fails, the atomic rehash falls back to a nested table, as
>   before v6.19. A nested table is built from single pages, so it needs
>   no large allocation. An insert then fails in two cases. If the nested
>   table cannot get a page, the insert fails with -ENOMEM or -EBUSY. If
>   the new table has 512 buckets, that is too few for a nested table, and
>   the insert fails with -ENOMEM.
> - A lookup in a nested table follows up to three more pointers until the
>   worker has rehashed once more.
> 
> Changes from the LLM patch:
> 
> Dropped the __GFP_NOWARN from the kmalloc_noprof() when
> gfpflags_allow_blocking() is false since the only non-blocking caller
> already sets the flag.
> 
> Tried to make the alloc_hooks_tag() multi-line call more readable
> (whitespace changes only).
> 
> Cc: <stable@vger.kernel.org>
> Fixes: c6307674ed82 ("mm: kvmalloc: add non-blocking support for vmalloc")
> Assisted-by: LLM
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
> ---
>  lib/rhashtable.c | 18 +++++++++++++++---
>  1 file changed, 15 insertions(+), 3 deletions(-)
> 
> diff --git a/lib/rhashtable.c b/lib/rhashtable.c
> index 6362896e4f099..f8ec85bc6e8af 100644
> --- a/lib/rhashtable.c
> +++ b/lib/rhashtable.c
> @@ -193,9 +193,21 @@ static struct bucket_table *bucket_table_alloc(struct rhashtable *ht,
>  	int i;
>  	static struct lock_class_key __key;
>  
> -	tbl = alloc_hooks_tag(ht->alloc_tag,
> -			kvmalloc_node_align_noprof(struct_size(tbl, buckets, nbuckets),
> -					     1, gfp|__GFP_ZERO, NUMA_NO_NODE));
> +	/*
> +	 * vmalloc() takes locks that are not safe against interrupts, and the
> +	 * emergency rehash runs in whatever context the insert runs in. So a
> +	 * caller that cannot block gets slab memory, or else a nested table.
> +	 */
> +	if (gfpflags_allow_blocking(gfp))
> +		tbl = alloc_hooks_tag(ht->alloc_tag,
> +				      kvmalloc_node_align_noprof(
> +					struct_size(tbl, buckets, nbuckets),
> +					1, gfp | __GFP_ZERO, NUMA_NO_NODE));
> +	else
> +		tbl = alloc_hooks_tag(ht->alloc_tag,
> +				      kmalloc_noprof(
> +					struct_size(tbl, buckets, nbuckets),
> +					gfp | __GFP_ZERO));
>  
>  	size = nbuckets;
>  
> -- 
> 2.47.3
> -- 
> Email: Herbert Xu <herbert@gondor.apana.org.au>
> Home Page: http://gondor.apana.org.au/~herbert/
> PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
