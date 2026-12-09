Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854269;
	b=4GcdcpLCqv/kgOl3PTUwz5zf1hfq6DSmpJgDXcqS5S5PaK1Pea5Fq6fY1dQhmtI/w0+/
	 7u5Sj6oxiCvZ8qWuUKciVCu04fE5qzhmj6pZ82AZD/48ZU5Z82KIvlgRLagfsfs5n03kA
	 qsMGo3xG5FlOETIkDevLDCsxESj2WObz8Yy3z8gE5NtUMmqYCtwJn08EDYpCmtn8eK4TZ
	 gvkdBNtU9bEC4Yg1LFA662yvHVWMdM1H5GuCp6yYFyhyzSc+DOK7Ge3CIq/gEkeQ8BFo6
	 n1h9D2QageT94Wx/bBfaqy583LeykoRAAmsEUN3M7Z1lBUll62KK5C0vYhS6h2ZqiwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854269;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Content-Type:Content-Transfer-Encoding:MIME-Version:From:To:
	 Cc:Subject:In-reply-to:References:Date:Message-id:Reply-To;
	bh=0pvlqalICO6AbSnIcCAe9tVq1lQKyclNemz96UZHIbU=;
	b=3OkjGs6DVaZmKzF0B1kmS6GV181yQQYYrR+ZLitMdIlKpFD1CVnyiilDlpj/UIYegid+
	 J50lx8w0fPOesLnlx5IG3mKObmoFSmuVh2p7LbKJulhzCkcMaJtEiZGjrpxAj1cXynQ1y
	 ipSYXyhUl2W1qQtZdG3adsFfsLWE0egProWvyHnouFdq7W9z6s3pxJffVFyzw9ZRJY+8r
	 dBzJbGinyPwm7gDh/K2EJ2ubE5OVkzLR5VimhiJavknLzYOUoGmt3sOrELCHW6gI7fE0Z
	 NrEGtNzcGtf6i+nsrXCFMqiNAYeGzsEK3LxX0bwtFExv4CK4k+pbxxCQnJDTaOvdNOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm1 header.b=HZ+vtB0l;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kefNKMvL;
	arc=none smtp.remote-ip=103.168.172.138
Received: from flow-a3-smtp.messagingengine.com (flow-a3-smtp.messagingengine.com [103.168.172.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E8AC606A336
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 22:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E8AC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm1 header.b=HZ+vtB0l;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kefNKMvL
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailflow.phl.internal (Postfix) with ESMTP id 5A0E11381BA0
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 17:11:08 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Wed, 09 Dec 2026 17:11:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:reply-to:subject:subject:to:to; s=fm1; t=
	1796854268; x=1796861468; bh=0pvlqalICO6AbSnIcCAe9tVq1lQKyclNemz
	96UZHIbU=; b=HZ+vtB0lJOtzJ+hdO1bZj5CIDbLEZgmhswjjPSU6O8XCfbc+rFq
	+6GyQCTPa+oTEC30dfQs93tGJsMAG4yAhpbGjNS3kypT00NMeXmrYanxBV6P7+th
	pXd0BSy8K4EZHM0gVUngZbmWShysiLSaJP99jIzDZ0cAaPzAf+NFrQgcOS1IlAhT
	dwLvWMEXZPtIm9O9LMc0AV95nN+wW7eH8m3YMZA+LUbL1dfAvMQk8TM3h1IXxk7S
	9gO/xQft9mVYO2KC5PuVyXSWHAV75gidHENEajulsSsy06C7thspX5I8A8+llDD7
	FpbCY5PZheIdfDU6f/zipLTMtDxgvjZfTew==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796854268; x=
	1796861468; bh=0pvlqalICO6AbSnIcCAe9tVq1lQKyclNemz96UZHIbU=; b=k
	efNKMvLQlsMJ8nJ4hfKlYv2I9R3YNpv9nsjY49ahffBg5RKir13wYgLH54wRBjYV
	JbtMtqvJhLQXCBiCiwAoghMzbOTxl27hwv+ZBVG8JVMgd5uiAJjXaJmwqtrYS8XI
	jdHyphVhUPF6X2OsUyUC7UwbCFwKW6EgkwArbFvVBqaN0Ww2phoLOme4JwqObnKK
	km/eY1U4h4K9tjufW4icmown0kFk2BmXBO191guVs/SxWWZHaJU8ZDPAZkJlfKFV
	FZhdwTJcOZ2D9FnRxlbhSvSOeUy7ad1zB0F5YkxFgNacASSrsrqlWwtRHOo5kxaS
	WyPBauPLOC2iiQDaNTlrw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796854268; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWNyeXB0b0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:WQ5+1VFVScCPK8clriQdpW6AKEkOu8sDQiRaA+bDsKULilq
	j90hd+WEOhefCwbkdJ0p5Wad9kP0CLxDRhKahJUi0k1mRJ3772nwpqq188eUxe67
	oB5yZ2lqw5Kz1f0ilYf17k6twB7UTZabmeRMMNFcKH4k1Ow35iFSmsg4cJw+XF6i
	AvbLsAojP3Tb5lQ0JY6KvQn5Um7ZRBvF+WFY9QG3MDtP5/Ww8iu6FQQ85tqVLkCU
	gdurKrClosJaeVIVrRz3i0KcIDIEdRiVaWPGnRIU1n4vf04cVY0fkJPpNTi/JXAV
	JbM4IiyqYJ2ghLbEEajuyfNwpqEO6cD4tYFGwOg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,reply-to,
	subject,to;
Message-Instance: m=1; h=sha256:2Dd74wVo9q9x2ELBCBtqlrfeM6OazinjlMu0BF9wdJ4=:iE/rl6fFSJrP22gofp3HmMT/Kk4Vt/Udv1t1OwQfePA=;
X-ME-Sender: <xms:-9EZawQLR4AEP9oHs7y1h2PY7C4CYAQ4ESIguVJMLyTm2SdlHDfY5Q>
    <xme:-9EZa_ZPnidowMI0SumTtN5Px_T4eza4wZWD5UVs0kor0Ng5DsYPQqURsvtYKpBAe
    RDOn1KRvgax-igv8_U7jCkDszMgXXenrv-ppA3zfK--WziP6Ep6>
X-ME-Received: <xmr:-9EZax71yIsM19ci9Ifm1qMifUs80r0UweZwtUfj9pT9uHhpUHly7L4Hedxy6j1pyCzm0rPEJn5yWLoMBr73bgNIMdu1mf8>
X-ME-Proxy-Cause: dmFkZTFMMN55Cx6RQJnCIqEUyDGqSHZb5C8rtQcBMhopXg3f8hoeXV/W+O8KMhmuIuu2jE
    krS1FCpGn/k2qX+hTmj++mKatQPBEnVfIXSDEeqYvL4PENUvG3z13dutgsqFu+NVW7De4i
    ZzyFuwCWlDbG5efCAci1Nxk6PyhEyqiQ5MwoyyJIEWxzpwKAUa1atYrF6p4s7ReBkCsduL
    5tw1FHCKHo89dSubnGBj+v8k7CeaghGhKaI2BjoAaxQoDPKrHhQRnVTVxneaHD/fCqlKWh
    Ie8G21txsk2lMb7RaChiMJ3SXcpevP4ox0L7icOFuuFCKAf/ECgmXSQdt0uU3Dlq89fgL0
    srKMfI0Qu5k3fpRRy2X8RFZGwTwl5rd6YkR8yuhOvAu7WR307IH/8ER8uZOGSbziXCCsiq
    HmuS0RvVn2DW+pGOu74KK6HCoxSerfYYZhKazOUgJD7PC0adpyinEjiCMJrBixdYXg0JZR
    X6nx1RZgiFVAW3cr/9JOSODiWa59/daN1nxJPEhGKaiMZR85C17rcJtEuVGn+s7LpipoHE
    V6lCU4qAVfmj+D3/1TRPD/eZiyBwRi3a5i/zZtlcF6szSIgAqJ/MNXxUKFkyh0c1UB/Dfu
    Z5sAOq3PRphtqB/xZ2XXFVCcouACrZc/sPuCPinm4S3uXznJEsE5AJw4azfg
X-ME-Proxy: <xmx:-9EZa6f4gtJkZl7lBt37xVy5Ro3yyuctnyNPnHS3OsTJnVz1PJaG7w>
    <xmx:-9EZa4eFGCc3oRG_KFkRJjdnE3pmxLzWxHXWsKh6qNj1doqb2MzWzw>
    <xmx:-9EZa_EXLdqTxnFH-z4kxmi0jjRBPdGOsA49eac31RkbPLHRHyglrQ>
    <xmx:-9EZa3HIDdFM96ewzuT-h9tMcbuppdDr2duObvTBc8ItPgLfZCme8g>
    <xmx:_NEZawrGvtu-xtMPuwvlzY_mJkDo3BAz_kqV6Bq_uyYlAHZTZQs3d4Ji>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 17:11:01 -0500 (EST)
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: NeilBrown <neilb@ownmail.net>
To: "Herbert Xu" <herbert@gondor.apana.org.au>
Cc: mt4022@columbia.edu, "Alexei Starovoitov" <ast@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Mykyta Yatsenko" <yatsenko@meta.com>,
 "Andrew Morton" <akpm@linux-foundation.org>, "Shuah Khan" <shuah@kernel.org>,
 "Thomas Graf" <tgraf@suug.ch>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>, bpf@vger.kernel.org,
 linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, tz2294@columbia.edu
Subject: Re: [PATCH bpf v2 2/4] rhashtable: Don't retry trylock_irqsoff
 lookups with IRQs disabled
In-reply-to: <axkYSTrGDgppjQvU@gondor.apana.org.au>
References: <20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu>
  <20261122-bpf-rhtab-irqs-disabled-v2-2-207aedcc2215@columbia.edu>
  <axjtnx02H2-ZAZ_6@gondor.apana.org.au>
  <axkYSTrGDgppjQvU@gondor.apana.org.au>
Date: Thu, 10 Dec 2026 09:10:59 +1100
Message-id: <179685425972.34864.4806585427097722225@noble.neil.brown.name>
Reply-To: NeilBrown <neil@brown.name>

On Wed, 09 Dec 2026, Herbert Xu wrote:
> On Wed, Dec 09, 2026 at 01:56:47PM +0800, Herbert Xu wrote:
> >
> > > diff --git a/include/linux/rhashtable.h b/include/linux/rhashtable.h
> > > index e5f5b9385cc3..746d62978215 100644
> > > --- a/include/linux/rhashtable.h
> > > +++ b/include/linux/rhashtable.h
> > > @@ -638,6 +638,15 @@ static __always_inline int rhashtable_compare(stru=
ct rhashtable_compare_arg *arg
> > >  		      params.key_len ? : ht->p.key_len);
> > >  }
> > > =20
> > > +/*
> > > + * A caller with irqs disabled may have interrupted the rehash on this=
 cpu, so
> > > + * its retry would never end. It finds the moved entries in the future=
 table.
> > > + */
> > > +static __always_inline bool rht_lookup_retry(const struct rhashtable_p=
arams params)
> > > +{
> > > +	return !params.trylock_irqsoff || !irqs_disabled();
> > > +}
> > > +
> > >  /* Internal function, do not use. */
> > >  static __always_inline struct rhash_head *__rhashtable_lookup(
> > >  	struct rhashtable *ht, const void *key,
> > > @@ -670,7 +679,7 @@ static __always_inline struct rhash_head *__rhashta=
ble_lookup(
> > >  		/* An object might have been moved to a different hash chain,
> > >  		 * while we walk along it - better check and retry.
> > >  		 */
> > > -	} while (he !=3D RHT_NULLS_MARKER(bkt));
> > > +	} while (he !=3D RHT_NULLS_MARKER(bkt) && rht_lookup_retry(params));
> > > =20
> > >  	/* Ensure we see any new tables. */
> > >  	smp_rmb();
> >=20
> > This appears to be unsafe.  The reason for the retry is when an
> > entry is removed from one rhashtable and re-inserted into a
> > completely different rhashtable.  It is not due to rehashing,
> > which is already handled by the future_tbl lookup.
>=20
> Question for Neil:
>=20
> Did this stuff actually end up getting used in the kernel? IOW do
> we have a concrete rhashtable user that moves entries from one table
> to another without going through an RCU grace period?

My memory is that there was already code in rhashtable to handle NULLS
pointers but it wasn't used properly and so I fixed it up.  I vaguely
recall that someone said that some code wanted to do this but I don't
know any specifics.

I don't know of any code that actually uses this functionality.  We would
need to audit users.

>=20
> Because this extra logic is now causing trouble with these NMI users
> and potentially creating more complexity.  If it turns out that it
> isn't used then we can get rid of all this complexity.

As I suggested in a previous email, I think we can remove that trouble
without affecting the functionality.  But if no-one is using it, then
removing it is certainly an option.

Thanks,
NeilBrown

>=20
> Thanks,
> --=20
> Email: Herbert Xu <herbert@gondor.apana.org.au>
> Home Page: http://gondor.apana.org.au/~herbert/
> PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
>=20

