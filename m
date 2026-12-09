Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806739;
	b=Wz1pfW4g7U1BAzCynAtd3uCBnHFZh/WUv6FwDDseWfnRj49lgGyOOB+0jFoFCiC9WA8d
	 w/Lymdi4fyUvg6zmJ3S2GnqJe+MBh8SZ4Mjw0awS6rc2LTefkSzIjEGOEGlez+3ZCfdGm
	 hXVib+21BhmRwKgXEa0vvUTJ+fiLa/nrLNwsypqePQt/l8tdhoKNlg6vQlpTqtA6vCNus
	 HfrtY23ugtVRm//ItHNWSB6vjKkh5IpzJgEe7S7+WcGrjY7s0Q12Ld3Zu5+/kFMrnzEXc
	 KS/nZslXDMkXHgW+0ZC1wA27Cy9q3jV45DX5D/xvZoTnUWqnI21Jh/DGEz3GZydOF7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806739;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ZrXryZPiuMg8gh7/CHehXn2XgfYmCfxSbXDWySvpm0o=;
	b=uzYzBHzQaPG8L/uVwXKOX09juKMHRPtaAxBwzDAQfl7uNRX6acHXf/Vd5aIFLUPwwlFb
	 8QPzdYAqeDDGV2l9tb4FAcQTkr7cehTv7GxeewoVXy+qd5QocUsWxiVJfyJYaoDPG4l9Y
	 eIrOTowjfStu+pldOPur+vp8PsxZCoovfyXU8U0bDs5iyfjWyOyFzt+41e0zaaYbSsUIp
	 bQBNczlKHNdvkDt/lBcecGD37OQGwap6wN4oVLBV7A1OvhMDg3fbbC9uJs00fY3WtzLj8
	 6ibGdBt3cdf3rS2YQSgGa7/cATonhxsP9CxWrT+PaIomT6e/CGp624CWZT1J8QIWmjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=h3xJCMlY;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704B4606A33B;
	Wed,  9 Dec 2026 08:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 704B4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=h3xJCMlY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=ZrXryZPiuMg8gh7/CHehXn2XgfYmCfxSbXDWySvpm0o=; 
	b=h3xJCMlYsUEGiHBTEARg191bsQDCSYm7nOMsXDLoXbrCy9CoWIxQRMA9ADGWlJyDrrAeciMPlcc
	UzSFLGItylKJIuOEOJ8fmHuFJGQfOLIGTGDxdqcrDAySrH7HEs7thnUneD6huDFDJWCHryPDiZggL
	pJWoJLqCzZGDL8XCCfFk2lrKhuyKTyCwzlLa/VkeDm3rRZDR12FKdbjnI2GM8b7MEzc1ZGZYpSQGJ
	hoPBnY6Pq6sQ9MrZRaBlzps4yxqd5girH0+ip9BEZkkL4961O2lcwDLZ1F0tWai/IQRK4wlzGKmej
	zbOmxnmQHMflwDPut7lYrYZMkQYu37stbEyQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.3 #2 (Debian))
	id 1xbDVh-0000000772t-2dJL;
	Wed, 09 Dec 2026 16:58:50 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Wed, 09 Dec 2026 16:58:49 +0800
Date: Wed, 9 Dec 2026 16:58:49 +0800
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
	NeilBrown <neilb@ownmail.net>
Subject: Re: [PATCH bpf v2 2/4] rhashtable: Don't retry trylock_irqsoff
 lookups with IRQs disabled
Message-ID: <axkYSTrGDgppjQvU@gondor.apana.org.au>
References: <20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu>
 <20261122-bpf-rhtab-irqs-disabled-v2-2-207aedcc2215@columbia.edu>
 <axjtnx02H2-ZAZ_6@gondor.apana.org.au>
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
In-Reply-To: <axjtnx02H2-ZAZ_6@gondor.apana.org.au>

On Wed, Dec 09, 2026 at 01:56:47PM +0800, Herbert Xu wrote:
>
> > diff --git a/include/linux/rhashtable.h b/include/linux/rhashtable.h
> > index e5f5b9385cc3..746d62978215 100644
> > --- a/include/linux/rhashtable.h
> > +++ b/include/linux/rhashtable.h
> > @@ -638,6 +638,15 @@ static __always_inline int rhashtable_compare(struct rhashtable_compare_arg *arg
> >  		      params.key_len ? : ht->p.key_len);
> >  }
> >  
> > +/*
> > + * A caller with irqs disabled may have interrupted the rehash on this cpu, so
> > + * its retry would never end. It finds the moved entries in the future table.
> > + */
> > +static __always_inline bool rht_lookup_retry(const struct rhashtable_params params)
> > +{
> > +	return !params.trylock_irqsoff || !irqs_disabled();
> > +}
> > +
> >  /* Internal function, do not use. */
> >  static __always_inline struct rhash_head *__rhashtable_lookup(
> >  	struct rhashtable *ht, const void *key,
> > @@ -670,7 +679,7 @@ static __always_inline struct rhash_head *__rhashtable_lookup(
> >  		/* An object might have been moved to a different hash chain,
> >  		 * while we walk along it - better check and retry.
> >  		 */
> > -	} while (he != RHT_NULLS_MARKER(bkt));
> > +	} while (he != RHT_NULLS_MARKER(bkt) && rht_lookup_retry(params));
> >  
> >  	/* Ensure we see any new tables. */
> >  	smp_rmb();
> 
> This appears to be unsafe.  The reason for the retry is when an
> entry is removed from one rhashtable and re-inserted into a
> completely different rhashtable.  It is not due to rehashing,
> which is already handled by the future_tbl lookup.

Question for Neil:

Did this stuff actually end up getting used in the kernel? IOW do
we have a concrete rhashtable user that moves entries from one table
to another without going through an RCU grace period?

Because this extra logic is now causing trouble with these NMI users
and potentially creating more complexity.  If it turns out that it
isn't used then we can get rid of all this complexity.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
