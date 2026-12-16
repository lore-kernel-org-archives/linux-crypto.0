Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410568;
	b=hI7Cx0lBOkRJB+PYcdfZ7J6radB1RcvpUq8pmUeS4zEttuWzC5vLIsJWjJVSaI9Do2CH
	 bacqLcALfu6VWPPLz0ijde0EIt+L21ZoEK9EbV8fFrMCv9t6v6T70ArYZGQ1AscAli70h
	 f2ZW7RNb9W7ND0GSJyWlLgZELJ/0MhHqQvnA2VmMA7Cam4bNPPfuApuMcSRRdqd4sZ0Wu
	 84MHDdRwJG2HvzGcbmSJoBik3iyHczXjvP1cSE75MI4bUwh7XOUH2ejmjDDG6MYfiRIgf
	 3I1+8NpmXUHxIQGwIZf1cib+yTzf65NtEmJin7edsYAaPBR0DV36wWE/EVNTHpFyUsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410568;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=qCA8NscnFKsB+chDpD7dXAXo+dhFV5BJHd5XL0ZunGc=;
	b=lLBJorVZfIsraetfvUO4NOGmY9JW4dDPNaI3hwCrXL/SG7zD8TDwfVyKq6O6/BTezHpK
	 QXibeD6iYcu9rziCW/g414Qi3EDJJCMPd3zWL2CHTT5X8LygT10GHugHzMiG824Rko+uC
	 /1zyNHEJi0J3xcrn6dRfu4+gvo32ksxARu8Owr3Z1M+abxSBW/sJTB9+OgORklE9MkMag
	 IWk4rFp37UoMqcRJ6XKD20WxV+r81TKa2I5zRaOlT5o0k0/9OTNsyo542UmDTcBBoCc1d
	 rMCoAtbntTVceVNpm1xd1py/hp8mKtQOB/PF1fKXK0skiiquUCjSfFtcNcWjy9Hun5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=pXy+DX5+;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A7B606A31F
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 08:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A7B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=pXy+DX5+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=qCA8NscnFKsB+chDpD7dXAXo+dhFV5BJHd5XL0ZunGc=; 
	b=pXy+DX5+m4/Ce2GdTEXwF6GZpkul4y9pg0NXjTPVqQVM8Aqn2YREn9X4HLEiyslBrSRMyWL95Xt
	H9BNhUCB2QPQ6z7Wde4aPbu7HmwRbEuONu5CeNXjCRbdFzYH1DLUvKZsKfcdnzP/PzDUaHEzRgn0J
	S0Rz9UeLqCadEzmONHgclHrVCjzyBMep2mT8Oulg8tjphIOyslJKduJqvqfBF1dKCmHTnJKOj0RXX
	Zafd62wWgSVITQc4Pzkg8yd5LHgoZPoxqdG5XXagxqSgBFOGwA6A5T3q093qvcPVllbMQIMRlCfW8
	rGzeAigyKM7A9Ei56YfNafcEzwy16nm1gQFQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xdkag-00000009nrZ-1iV5;
	Wed, 16 Dec 2026 16:42:27 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Wed, 16 Dec 2026 16:42:26 +0800
Date: Wed, 16 Dec 2026 16:42:26 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: NeilBrown <neil@brown.name>, mt4022@columbia.edu,
	Alexei Starovoitov <ast@kernel.org>,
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
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	linux-crypto@vger.kernel.org, tz2294@columbia.edu,
	"David S. Miller" <davem@davemloft.net>
Subject: Re: [v3 PATCH] rhashtable: Rip out unused null markers
Message-ID: <ayJO8jx0OAqs3HFq@gondor.apana.org.au>
References: <axjtnx02H2-ZAZ_6@gondor.apana.org.au>
 <axkYSTrGDgppjQvU@gondor.apana.org.au>
 <axka6jsj0el_pMLF@gondor.apana.org.au>
 <179685458474.34864.12946282341720380272@noble.neil.brown.name>
 <ayDa6MPH1bHBJ05h@gondor.apana.org.au>
 <ayDgAKDznx-wGogi@gondor.apana.org.au>
 <ayD6e6pN6vv1jyGS@gondor.apana.org.au>
 <11445ea1-fa5a-4eab-ae52-0397b87c8471@paulmck-laptop>
 <ayIOBJgh5OOBA-eS@gondor.apana.org.au>
 <49690741-c828-4bec-a672-e1413fa2cc5e@paulmck-laptop>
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
In-Reply-To: <49690741-c828-4bec-a672-e1413fa2cc5e@paulmck-laptop>

On Tue, Dec 15, 2026 at 09:58:14PM -0800, Paul E. McKenney wrote:
> 
> diff --git a/include/linux/rcupdate.h b/include/linux/rcupdate.h
> index e498e21172da5..2d01b6bea079e 100644
> --- a/include/linux/rcupdate.h
> +++ b/include/linux/rcupdate.h
> @@ -575,6 +575,23 @@ context_unsafe(							      \
>  		smp_store_release(&p, RCU_INITIALIZER((typeof(p))_r_a_p__v)); \
>  )
>  
> +/**
> + * rcu_assign_pointer_release() - release-assign to RCU-protected pointer
> + * @p: pointer to assign to
> + * @v: value to assign (publish)
> + *
> + * This is like rcu_assign_pointer(), but without the optimization for
> + * NULL pointers, so that all pointers, including NULL pointers, are stored
> + * with release ordering.  For more details, please see rcu_assign_pointer().
> + */
> +#define rcu_assign_pointer_release(p, v)					\
> +context_unsafe(									\
> +	uintptr_t _r_a_p__v = (uintptr_t)(v);					\
> +	rcu_check_sparse(p, __rcu);						\
> +										\
> +	smp_store_release(&p, RCU_INITIALIZER((typeof(p))_r_a_p__v));		\
> +)

Since the conditional is gone, the local variable for v is no longer needed:

	context_unsafe( \
		rcu_check_sparse(p, __rcu); \
		smp_store_release(&p, RCU_INITIALIZER(v)); \
	)

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
