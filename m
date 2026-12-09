Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795826;
	b=CnQBwCcBbesECll9AWe6ilBhapInG0YTQQejkyQI0j1T3+gLhQfU0ens0XP1/nUOuVwa
	 89SoOKAQMCViLRZqN6Z7y6Zz1bx3/XcfX6bIRxG/rZ+yF4tk5mqfjybtoFO8HnsaW3eIf
	 TuzdPbADpa+jZQWWc61wxBRmKSc2WcrE5RSO4mWStLySMBlt+ss0rmX+lV0w/TSN1woc0
	 3tVY2DD0mwjybWNSpneAw9kdpSonQ6gBaSIdwbuV5iErTytyylV5JSsIuUyi0c46jq8s3
	 gngA/ezKCJ5zQqJ3h70eo0go6AbSOhrsVJJaZh9bUIWJkLJ1NFEmOVWqYJ84JDKZMUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795826;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ZkFAqCPrLKU/dz0w7cYlFD4lLChbtRnU0sG9oEvBzvU=;
	b=2UyIM7wYcD/x/+FCUSPwP+s86dQ7FhiXeEmHpmklLgFEbGOd1NGSwYdTRqnepipCObhf
	 0qzwY1sxQVbhXwGEoweS3j6fsL7qQ/vDhuq1hk7tq7CBF0Za5DXc0HlkN6uASRN6izD4X
	 xfrz3FJadjjWk3ypDp9FCe2vRTg8I60ZoY+YdPZtVPmKnioZkBFO9zrnmJdFb+hlVGETz
	 a7EJpn8wMjNXl5USf7xzI/xRq4zFVEAyDoDhssGhQ3zuEgl/mXJ5AbeAVMasd3/ZzyWzN
	 GGXHbmEsuJYvbFdg/1QhhP7jGkoRSC1htnomdVHBqRV6n3uzaKw+vmMOcU1x+YTPugw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=A0EGylel;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4106606A31D;
	Wed,  9 Dec 2026 05:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4106606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=A0EGylel
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=ZkFAqCPrLKU/dz0w7cYlFD4lLChbtRnU0sG9oEvBzvU=; 
	b=A0EGylelLXBRS7BfZMfkzeX9k0jkDJyTfO0Nbwemzrxh3GJJrbvotTyFKeAI/b+ri9imI0CeZJd
	H1XfJ2PapRZen/zz1NIUawfntYqogiVRXCa94SJR/gvskIID1b+86n77NO5QIviOcICbbFa+cWhGO
	PJvwMisTjnEaMSb6fCaiVW5lmbjn5HwE4ZIsGjqTsnyJNx/ZlZnII6VJxiG5zbPS/HBULlo7Kb4dC
	MEtwsNVH0qR6CUIbkYUrjAr+dXBROyLogpA/er6GLj3/bs1srXfQmNk+JA7YbmPFDscP6iluUKUsp
	qUKf3Cty4jbg1sle6ilMm7GE/gWfMtwslNUQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.3 #2 (Debian))
	id 1xbAfX-000000073vB-2xPG;
	Wed, 09 Dec 2026 13:56:48 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Wed, 09 Dec 2026 13:56:47 +0800
Date: Wed, 9 Dec 2026 13:56:47 +0800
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
Message-ID: <axjtnx02H2-ZAZ_6@gondor.apana.org.au>
References: <20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu>
 <20261122-bpf-rhtab-irqs-disabled-v2-2-207aedcc2215@columbia.edu>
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
In-Reply-To: <20261122-bpf-rhtab-irqs-disabled-v2-2-207aedcc2215@columbia.edu>

On Sun, Nov 22, 2026 at 07:25:13PM -0500, Mani Tofigh via B4 Relay wrote:
> From: Mani Tofigh <mt4022@columbia.edu>
> 
> The rehash links the last entry of a chain into the future table and
> then unlinks it from the old chain.  A lookup that walks the old chain in
> between ends in the new chain and retries.  A caller with IRQs disabled
> can run inside that window on its own CPU, e.g., in NMI or in a kprobe,
> and then the rehash never moves on and the retry never ends.
> 
> Don't retry for trylock_irqsoff callers with IRQs disabled.  The lookup
> moves on to the future table, which has the moved entry and all entries
> moved before it.  The rehash now stores entry->next with
> rcu_assign_pointer(), so a lookup that walks into the new chain also
> sees those earlier moves.
> 
> Suggested-by: Mykyta Yatsenko <yatsenko@meta.com>
> Signed-off-by: Mani Tofigh <mt4022@columbia.edu>
> ---
>  include/linux/rhashtable.h | 11 ++++++++++-
>  lib/rhashtable.c           |  6 +++++-
>  2 files changed, 15 insertions(+), 2 deletions(-)
> 
> diff --git a/include/linux/rhashtable.h b/include/linux/rhashtable.h
> index e5f5b9385cc3..746d62978215 100644
> --- a/include/linux/rhashtable.h
> +++ b/include/linux/rhashtable.h
> @@ -638,6 +638,15 @@ static __always_inline int rhashtable_compare(struct rhashtable_compare_arg *arg
>  		      params.key_len ? : ht->p.key_len);
>  }
>  
> +/*
> + * A caller with irqs disabled may have interrupted the rehash on this cpu, so
> + * its retry would never end. It finds the moved entries in the future table.
> + */
> +static __always_inline bool rht_lookup_retry(const struct rhashtable_params params)
> +{
> +	return !params.trylock_irqsoff || !irqs_disabled();
> +}
> +
>  /* Internal function, do not use. */
>  static __always_inline struct rhash_head *__rhashtable_lookup(
>  	struct rhashtable *ht, const void *key,
> @@ -670,7 +679,7 @@ static __always_inline struct rhash_head *__rhashtable_lookup(
>  		/* An object might have been moved to a different hash chain,
>  		 * while we walk along it - better check and retry.
>  		 */
> -	} while (he != RHT_NULLS_MARKER(bkt));
> +	} while (he != RHT_NULLS_MARKER(bkt) && rht_lookup_retry(params));
>  
>  	/* Ensure we see any new tables. */
>  	smp_rmb();

This appears to be unsafe.  The reason for the retry is when an
entry is removed from one rhashtable and re-inserted into a
completely different rhashtable.  It is not due to rehashing,
which is already handled by the future_tbl lookup.

The change to RCU_INIT_POINTER on the other hand looks like a bug
fix to the commit 46c749eac979c0bf280f760971367e9babe4d05f.  Perhaps
it should be split out into a separate patch.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
