Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862762;
	b=wUP864ivLGarXTUob6sZoU02dWWBMI0EijZ/Liajn+Iw1ZmAdL6e1g49OnYmJZg93+HZ
	 TNQqNT80xhA+PkKo6IflkRAksUioVfDqBDtlt8zy/P4tXKUS1QioeHSyr6nC/s8liu4hF
	 GcOpiCuGxhuZFRojK9iukWT84/0Z7wQBjalS4FIjWh+b7gcg8vg9yGjpGFdAkdoFRxiAQ
	 oL0Ar+s0Tst253zTMspgl3eJzux6hlm+1UemByg5hFpxyS8ok2LR/AHJUj9Kpu3pfkaei
	 nRJzuDsAhfyaqe5U6+/KkZM3eVNd8jmzUs/Hsvz2QCTnk0QmNKbedV2ZlmENl0/W1Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862762;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Content-Type:Content-Transfer-Encoding:MIME-Version:From:To:
	 Cc:Subject:In-reply-to:References:Date:Message-id:Reply-To;
	bh=N2n4p383X+PNeS+gmGI8h8p2n93lHSCIVvR6z2oJ8ZU=;
	b=GnBlOp+f6J/4E5gAPrC8OUlcxQFOuRBhMAXYZVkLqg4jr99j/GxmIRVH+BMRZDuYpNJ6
	 pQVu1eJsFYZteZuZw8O6E2pp/vTEs06lRrtFYD602/KySnAVN8GJAML39umiYoWOTz1zm
	 ywqqI/nhBvZvprcyOJ9M59fW5bx9pNLS3o76rVEIVWZCqy1ZlEoFsTFuslMzDpwhfv46W
	 z/+WzGzPbfLcGwdfsxAmlna0sqC2mkNFeG+XdPdKjCDLJcG6hbKfPbAJ6FemZn5+UKIsV
	 2vHHysakCG3U75v94JBwkY8AujRl7iKsX1D++CwkV7lkuoW7Yrd66wlFM9Zsrauo3QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm1 header.b=L+3U5Htw;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AaVgIao1;
	arc=none smtp.remote-ip=202.12.124.137
Received: from flow-b2-smtp.messagingengine.com (flow-b2-smtp.messagingengine.com [202.12.124.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CBF2606A323
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 00:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CBF2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm1 header.b=L+3U5Htw;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AaVgIao1
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailflow.stl.internal (Postfix) with ESMTP id F07061300914
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 19:32:40 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Wed, 09 Dec 2026 19:32:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:reply-to:subject:subject:to:to; s=fm1; t=
	1796862760; x=1796869960; bh=N2n4p383X+PNeS+gmGI8h8p2n93lHSCIVvR
	6z2oJ8ZU=; b=L+3U5Htwn9TtHKhBztKWuh9JA6i30RhkTveGObr2D62Y6LFXVtk
	56EcAIPUkPxf3TecQf2ruaw0BOzwz3wFDLAhIVvyvjwN063kBMfDqkNdd4f9QWOT
	TdiMpzM6tOScoG+JdGSkaw/yzgwkH/1WXHpuT52Auzbt3TV6cmjPuCaUt6KP9Eyy
	QVYBlN/0ysEFTaBSC1RR7+glGUrZWRcpcT2arQ/F82vEfzH+JrRERycko7c+JzkU
	U957KtsvWERaX8TSl7BI9F0rpXwQvDwDxKwcjiheb1GdgJC7yb4a9ssnjsUOH8TH
	/p4AMee+pBCfXXgP9kvGgFrDu7nRKrVEVHQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796862760; x=
	1796869960; bh=N2n4p383X+PNeS+gmGI8h8p2n93lHSCIVvR6z2oJ8ZU=; b=A
	aVgIao1kJFlVg5BSN+bgw6KY6acAxiq0yaNqpzgPvUc5C0u2CNUtUTYLAoIlY8fC
	kre4rH56PPrEWWFrFr13PLQQoyZzPXBnlOIxjfEv0nu0IYESYZVGOZ1QSxJhqo1h
	a9bruOJi5fsmKEepxkAcqFzHZU+J2GwLimkWXZFlTCZrIBA6YBo9g2dBvg12Ly/M
	IPlUt1K5GStSCqS/ZzzJPAWJ8qdf/DYVhybJiO9eXeD91APFKufI8lhelyiJjJM8
	BHBXbvT3QZ3DZmQtPzoCGledtIupBDy64U5qfRYqwim/OsEf5DsDEPuFKWC1urVU
	86b4JcH6ZRD18oD0+3XIQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796862760; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWNyeXB0b0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:JVxZ5v8lZ8pHAe4ZcUUpZ/m5Mrv7mjtBekuhVgwSMy65YaF
	ZQU2N/LP4WPB6WmPZ5ULfrhIurdrUrpF9ifB29c3TNY+hO+Oe2aA0lkDeUFwzgic
	oTYyEE53yOZJDXDIm5RrF++r2mxwzKPtPMFTkgf7m5r0wHcXG+tnLEMKvbns232X
	QPMg96NXp+4EEgEp1tik34TGQP1ttfqBNpc0s5xfTXfjXLtnFJB+nV1xNyBoCVyO
	h8DqZ9VCOCgPmNAmtbCoLW/AGxg4t+cXQRaVZXw2fFjx6CRPAyEOCRFKfckFKEp1
	1U9WdgSaBdSRHzry5whm3Y5uEEZ8YcDrwBBhO/w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,reply-to,
	subject,to;
Message-Instance: m=1; h=sha256:3PGsvmqxFKUiWu1uCvD7N8Cm8zQ8MMm/tVP9U5kn1M0=:Tf5nvhpuiVmt/OB3kQpwuXsWiF6CJEqvSPfkwPqR6Ls=;
X-ME-Sender: <xms:JvMZa1NocvkdQhFziaLYkbfdq0un1ohtp4l9AeU5hRSGLorLJw_q1g>
    <xme:JvMZa7fitoy9WNR8MQFt75dl6cQlPI6QjtXNnC15BI7UGMVCkSFyppWsX0WHOjzGU
    wGB0Wtisav-tsce4ntqjyLgDuQ41IAm6QKfg8BP1aXkJqfNBEc>
X-ME-Received: <xmr:JvMZa8yYVLI_CC7HQqLX2Z8A0kDbyuRucqz8nVNTWtH_PAyxwChLsVji5iTNsiwCkul_rrlLMAWFMoN8fbBSKVlZzJmR9gw>
X-ME-Proxy-Cause: dmFkZTErBZpaxJq3uSeYeXz0ZhFJK3u+IZUlUyQeRLBEP74FKA8RDC5JVg6aj5JQ1obS5E
    XXU58HAPlmROTjrIll87L8e6nponqyJiJ9SY0A53QIHxa6fdKN82EMiKSxMI5MeOVnFEfM
    hm8b/S4DVd2G/asngadDiLZzDhKN5NurWoL9mcHsSLlZ4/sd6UPEz+Ip2jdcjv9lDbxGVn
    zEny3Zr1xpXEpLjKlKv4t03yaBHiEAF2tpnb/NSyt11112RAU+1wKUsB6BIusAMOvdcZZY
    ENdxLKnZNXcywwJ7QyuqALfrSGeSoQftbqOLbU78klRJitGxaiF42MNf+t6Olhsc1ZjNKX
    S8aRyaHkxPLy5SDovsrvY0Hw5mlOh1S62rlvuQ6kfRIXcMM6kQWw5uvyRjeCZqTIKSmgKL
    NugrKXXktC/KVhwsUtCxcyKL3vpQ1FRAM7yHBR9yPYLUB+AggefEFI5Mees1rrnEIxcx1L
    DhnBjK7mW/cEUl7Lb6f7sda5QUDAUqELXIr5zPfrg5i3q/gU5+qu8rqwDImXp5K3WN7w9x
    h6dcbgAcA6mLqqQEuWJ1TnSxZMFrCJOkD8zA4z/GKa0jK96BoRvC8TlcfEJ+mTRvF1QI19
    sZFp+zYOKH0/TPhbtqFpK8dcLTcWunu8z6TkXvObmFkbF2jS3QK916pIAnBg
X-ME-Proxy: <xmx:JvMZa0jzVoFZb6N-dFKyoEeQm0KWRkudMesIxiHIzPzalxk9HRxbEg>
    <xmx:JvMZax45Sek5RWVVoPuzdElwHmaLebmPZAos93LwRlmC7iEel3mh7w>
    <xmx:JvMZa5pWUiFf9VpLYCnmH7JmP157aojGCF4Ha1dQcNz421wSaOjWMw>
    <xmx:JvMZa3ULeJgrmM3GrJnkn5ky9eEQK_pMp85Ib_mxizdAq-qvKUBWGA>
    <xmx:KPMZayM39tVsbye8VmMBm4S7cMXjY5V2WeWUUULhqg_qxcdEItdIgrmc>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 19:32:32 -0500 (EST)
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
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
Cc: "Herbert Xu" <herbert@gondor.apana.org.au>, mt4022@columbia.edu,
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
Subject: Re: [PATCH bpf v2 1/4] rhashtable: Add trylock_irqsoff for callers
 that can't spin
In-reply-to: <DNCIGK1J9845.2FRTH78ZTZY8P@gmail.com>
References: <20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu>
  <20261122-bpf-rhtab-irqs-disabled-v2-1-207aedcc2215@columbia.edu>
  <axJF-QDb1VlRdOLl@gondor.apana.org.au>
  <DNCIGK1J9845.2FRTH78ZTZY8P@gmail.com>
Date: Thu, 10 Dec 2026 11:32:28 +1100
Message-id: <179686274847.34864.3178311935959957492@noble.neil.brown.name>
Reply-To: NeilBrown <neil@brown.name>

On Sat, 05 Dec 2026, Alexei Starovoitov wrote:
> On Thu, Dec 03, 2026 at 08:47 PM Herbert Xu <herbert@gondor.apana.org.au> w=
rote:
> > Please call it something more obvious like used_in_nmi.
>=20
> It's not only NMI. rht_lock_nested() calls lock_acquire_exclusive()
> with the bit set. With lockdep a prog on the lock_acquire tracepoint
> runs there and in_nmi() is false.
> How about "reentrant" ?
>=20
> > But I have to say that I'd rather draw a line and say that rhashtable
> > should not be used in NMI handlers and if you guys need that please
> > design your own data structure.
>=20
> BPF_MAP_TYPE_RHASH is uapi since 7.2.
> Are you suggesting to copy paste the whole rhashtable logic
> into kernel/bpf/ ?
> We can, but that's silly. no?

That would be silly, but that isn't what was suggested. "please design
your own data structure" was the suggestion.

You seem to have need quite different from the various use cases for
which rhashtables was designed.  Maybe you don't need everything
rhashtables provides, and clearly you do need things that it doesn't
provide.

What are your actual requirements?  How important is raw performance?
How important is handling very large numbers of elements?  How important
is protection against deliberate hash collisions?  How important is
re-entrance?  etc etc.

Maybe an rbtree would suit?  Maybe a simple llist beside the rbtree so
you can always atomically insert in the llist, then if you successfully
try-lock some lock, you can move everything from the llist to the
rbtree.

Or maybe that is a terrible idea.  But give the number of requirements
that you have the rhashtables doesn't easily support, it seems
reasonable to ask: is this really the best data structure to meet your
needs?

Thanks,
NeilBrown
