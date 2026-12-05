Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796444593;
	b=rdYRnA6Y141A+Hz1d3XHR7+Zg4TEinbT4ObRRzmfEOnZutSMHjtEjSdPScbsFMYRfScF
	 qL6c1eLcMt0kAorcGIWtmzzsrYrJy4n8K/gFaIoTcGl7stgrbCQv9LRuRPyTKGL1jSyac
	 xq+W7sdWn50PSv+b4i/A4+EFLW9YzV+4l8yVp6ycw2lOi/PK3dVzsDaOgsU3vnH5fcbcn
	 cJTfNq3EAxC16AZNFbEn9JL85dYBBuCvU8V/uxnqtaI9y2wMeAqbSi06gFGHky5N4mYs4
	 gmJ8vDKqGTaChYwcb3x/vo5Y4CJ4es/MCXvrM0EEWbTtaW334UXOdDTd06/tPQMnPhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=vn4ETXVKvwXCrfrRU72UZTohBCZ4L+l3i9k2DU8rTVA=;
	b=q+mlyesitSfud5n0WEsLPMd0NyT1JBryRMW2EvTiofsY5gMV+32HLtEmhgVy7+xkuhmk
	 W6YZOhF/kq3VmALqQniwvqnjwTS8PeamWL0uTBrRAkDX+OCCeKxdxOofrxlZ+BszI66BI
	 sRyEd9nh+cbMtyiqbpwmn3V2/SjRUTvaZ+ZkyN9qSL9MAH6zPhuafCF8zRqkmbprJ3Glh
	 0a1kMEaUNbjL+hiQiJBFlsg5P2so9vTLViyC8+Pfk4L3oDPsM/N9G0vUmtjyU6d/LjmnK
	 oKfeE25XdyDNirgI1SEn0oOWJP8OODyFBUpTGowbkzada/0Ntlod8tsd5UtK49KnXwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZ8A1JXB;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385AA606A330
	for <linux-crypto@vger.kernel.org>; Sat,  5 Dec 2026 04:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 385AA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZ8A1JXB
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso989999a91.3
        for <linux-crypto@vger.kernel.org>; Fri, 04 Dec 2026 20:23:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796444592; x=1797049392; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vn4ETXVKvwXCrfrRU72UZTohBCZ4L+l3i9k2DU8rTVA=;
        b=tZ8A1JXBRqxCG9u0LySDqU/Wp+Y66bPhMnOyETyhW2zzcoagCBJ0WfgYsy4xM6p5zX
         pKT4KlWSve21rgBzYodrV5uR1P43ZLdNseDoQlRv2FlWtKUvifuictSAe+mnHNuJEpb4
         /S24xoqx6wmzrxEe6YFqhedNy7j9XtzcjP986Krr8PSdQxXwfBbZFcSJA3ob6FS16D4I
         Tx1eRjHOU2Cvx4RrhBszEhyCowi91kxes33Z3TTGfp9ldSQ0nMoo9LfKQxONbuSD8Y3I
         eTiQxToh7BpErcDBAIeMj4+gMxWn61YYPqgj2jk5laV/sU2s98ZMZbTnd7oxAQREcyqG
         cjnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796444592; x=1797049392;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vn4ETXVKvwXCrfrRU72UZTohBCZ4L+l3i9k2DU8rTVA=;
        b=kTBKrORTVY03PvkyLj5dJ3p28l+haieSir8z+scYVd2wVX0jLXGhKsiVLrVfUdfXsE
         31L9Vx5OTunAHY8/43oJuZVZJ7/vnf1OM9+zLhdpxdD5R9+A7xpwcy+wA1wScsiIcIy7
         AJI70Jhbu+DGpW/mIl94pvK0hvowUKLxLupBfzIOiC+4DeytAWCPAdO5fZD9LUN4RHa5
         vnn8QTP88+4MP4jDNTd3kOFGfWf9vwnwN1d7ceXS2pTDzGSHjIPIjsc1mwtNdQvm1LJH
         VzUJykzc1PSDYQvrYIrB94d9cfNzpLJV3TB9D41VxvfuKldhsHsim9rwrLpFXGhYZauO
         hKOw==
X-Forwarded-Encrypted: i=1; AL+hErFl25OV9jrNDtqSZBBI0Jn0LatsdTqJhSHnn/J4FWbsB0bC0E3/es0nao0lIbi5wpU1imB4QcK4gRzxFhk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGrtJMkWjsJ0E8qCOmE0ire4rqdu7QOAEpsumJlUjoTQ/Vod94
	1JtXZrgrAp0CN938P30ZJtnEAXFxlcfRRVJCxWUCHRSl4wqU+Yg9jiIL
X-Gm-Gg: AZFdTZcimWNBUYyL3k2mo3ntQPxLA3GU66HcnUzmyDYAOBbTJSYdu7k60FIXCXmpqx7
	1gwZRiqeTY0MP0+18VOV0uE0RUN8rbO2c1AMfw2FXCiEORHQPLMl7z6Kbc91CFpPSll2Dq+J9vR
	/n2aTL/qUcdqUy66QBBcENwSIkxaKEsyOhwr7iEUZIN1y5r2Xz7mAYFxo3dhvFI0n5EIO+P8yZA
	6b8mc2SyGKYM87VG71zX2pVSYrAqqWunIzk/vrUlYf8rZbJysctzJyYtEOu4814sKUo+Z6dvAMN
	zFXPsgf1OH2NJ/IQS0JqEI3bOA/ZAa+oagi4Y6dNzCbyn/UGI5OvqEagvAQMeAB69/cDFnRaGG4
	9Ar63kfoddXVzPM0yrRzCXoSc+UfV84pHMaxMxXWd6GxUKD4QxUVoWbzgOoEFKhxfxmHIoSms2c
	MAsAM6tSF96ENpDBR8hK2mqc+079cm8NKjHpYEsWmWJZYQonk55aEaRzZhTYV5m/MXIZj/I7bU3
	Tyi38BjyymAEjaEYFS8Ed/y7YB3ux6DkgGcGfFe4Xyjcp7pTq3kCODjJBdD2O+oZ6Xtl6HRrMD3
	D25n14J2mOH02+i6PssCXms/qf51Wj5+Nr7fh1sFQYsVTJC8OXd/lFJdUZpO746Gsfh6awfTv/6
	QaakpStHk6yn28+lWMUB7Bz/zo28uR1rPG+0=
X-Received: by 2002:a17:90b:5848:b0:3b3:ab75:c94f with SMTP id 98e67ed59e1d1-3b5e060703bmr3479546a91.31.1796444592089;
        Fri, 04 Dec 2026 20:23:12 -0800 (PST)
Received: from localhost ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm12170591a91.16.2026.12.04.20.23.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 20:23:11 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 04:23:10 +0000
Message-Id: <DNCIGK1J9845.2FRTH78ZTZY8P@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Mykyta Yatsenko" <yatsenko@meta.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Shuah Khan" <shuah@kernel.org>, "Thomas Graf"
 <tgraf@suug.ch>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya
 Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>,
 "Song Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>,
 "Jiri Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>, <bpf@vger.kernel.org>,
 <linux-crypto@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <tz2294@columbia.edu>
Subject: Re: [PATCH bpf v2 1/4] rhashtable: Add trylock_irqsoff for callers
 that can't spin
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Herbert Xu" <herbert@gondor.apana.org.au>, <mt4022@columbia.edu>
In-Reply-To: <axJF-QDb1VlRdOLl@gondor.apana.org.au>
References: <20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu> <20261122-bpf-rhtab-irqs-disabled-v2-1-207aedcc2215@columbia.edu> <axJF-QDb1VlRdOLl@gondor.apana.org.au>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 08:47 PM Herbert Xu <herbert@gondor.apana.org.au> wrote:
> Please call it something more obvious like used_in_nmi.

It's not only NMI. rht_lock_nested() calls lock_acquire_exclusive()
with the bit set. With lockdep a prog on the lock_acquire tracepoint
runs there and in_nmi() is false.
How about "reentrant" ?

> But I have to say that I'd rather draw a line and say that rhashtable
> should not be used in NMI handlers and if you guys need that please
> design your own data structure.

BPF_MAP_TYPE_RHASH is uapi since 7.2.
Are you suggesting to copy paste the whole rhashtable logic
into kernel/bpf/ ?
We can, but that's silly. no?

Can you live with the flag under a better name?

