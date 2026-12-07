Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671346;
	b=zY8HLzNIuFVzf9BMMpxuEV0Z/NU9cIlHPsZRRIl55TaJjknSCxFaHl2MtN4K6Au21zwc
	 sHRaAZvsGgLzbZQxcR6XC2kiGKs49x6CjdsQQ6L63asSqeKpyIRksEPbouyZ4S8BG5+oR
	 xV8XOMCpwj0As/qwKHqlCTvKhQifTS+wNIWZlBoxilZQ4IJ4w+Sd1yeDYmmRjEbupFTk2
	 4eKYbHefimCoTTpG6stgmtgo1IG0WVefzqrOWS9/245hyu475Ykc9ftekrRvqi35ixUCB
	 F+fW5TDaV5CCcQyRUrZE7L4mryHKJtK9pmDSX4SYMvGLCrlJca0QiYR2Inc2PGaHqfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671346;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TGr33C/AV+LnrM1SkgX1d+JfS69ue/wNSLIGEPR8mak=;
	b=V9xgUVv14v9B1V5QiXu7ixEqAvqBYfH7oqVefDK8nvYgC7rHEz7Bk2csE6jgChov2hPF
	 zq3ImMsEC9E0xKIYM7scFAlKqpmqQ3adyG4ZeWdBTmJgnj5bnvFPRaqyrvPljDat5aNom
	 o4d6hoCk59BvUK+BvnphTOSLoivLG99INIJUrZfoLOmHlb5A/36xSo9/pyTiXKweEAulv
	 7LL4oa6tXubl5xpB8DIHoEZoYWeDMrhrrZYCPI9n0jLnC2hXS6SVwXdfmnfk3Ys1YzYSA
	 rSwf8Yywjq/MNFIediPdWGa9ohEe/IZW21TezbC+5ApcsFEAmPjsn9s4i6jMAH4ggYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZAb3hjwp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE7DE606A31D;
	Mon,  7 Dec 2026 19:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZAb3hjwp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 120301F00936;
	Mon,  7 Dec 2026 19:22:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671345;
	bh=TGr33C/AV+LnrM1SkgX1d+JfS69ue/wNSLIGEPR8mak=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZAb3hjwpAyOPURrsvx5T8ccAe1M6T7bpBVDyzviIeO2qyaRANxrTfanyiEQr5oPyP
	 bf95BAqSXoDquaGKIPKxth25AOB6l+d8QBmtvCDrWASmk6TViZ7HUHbqpWu+lzPzTS
	 yI1vruV0IjFfgRg64P2wkXA4EFlCxW7FnMIxb8kv0tuD5zONg/JkwlgVbfNJRMzR2k
	 IUuEQ58IKRwOOmHJp2sR9s12H+kUW48BKHV7TXLol4RMyjAAPWJ5fTHsKcTUzzhoVJ
	 Hnl9mRCVRrk+ieaDxJjXmCf4QRZG+UdHVd1GEcQh8XzU1JuOUPrMzcSt727xFzVMM5
	 ipzErbI63CQ9Q==
Date: Mon, 7 Dec 2026 19:22:23 +0000
From: Yosry Ahmed <yosry@kernel.org>
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
Subject: Re: [PATCH v5 8/9] mm: zswap: Refactor and optimize
 zswap_store_pages() batch operations.
Message-ID: <axcHGVsHU-iawF6f@google.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-9-kanchanapsridhar2026@gmail.com>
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
In-Reply-To: <20261201053711.8090-9-kanchanapsridhar2026@gmail.com>

On Mon, Nov 30, 2026 at 09:37:10PM -0800, Kanchana P. Sridhar wrote:
> The various stages of zswap_store_pages() are broken down into routines
> that work on a batch of data when a large folio is being processed:
> 
>  zswap_init_entries()
>  zswap_tree_stores()
> 
> The struct zswap_store_context is used to pass constraints and data
> among these batching components. The resulting code is highly simplified
> and maintainable, where each of the batching sub-routines of
> zswap_store() can be optimized modularly.
> 
> For instance, the zswap_tree_stores() now does the zswap atomics
> counter increments, getting pool references, getting objcg references
> and objcg zswap charging at the batch level. A new
> obj_cgroup_charge_zswap_many() is added to enable batch charging of
> compressed bytes for multiple pages/incompressible pages in the batch,
> in order to accurately update the MEMCG_ZSWAP* counters.

Too much is going on here. I think it makes sense to batch objcg
charging/referencing, and pool references. Please do those in separate
patches, ideally with incremental numbers.

For the other refactoring stuff, I don't see the point of having them,
at least not in this series. I thought zswap_tree_stores() would hold
the xarray lock once and inserts all entries but it doesn't seem to do
so.

Can we drop the rest?
