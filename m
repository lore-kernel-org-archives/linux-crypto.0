Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797381553;
	b=jyYXggieyWvs4PLEPaKDWCcaHieH+sNh1m6xCIbtOUXMqdQmGcAtklgJgpDxQTZPXzsx
	 zJq4kmydduppzEc2sBsqrLPR5Qse7EeF5lOEq9iurvn1GJDV6ierTPvgDoUlZBEa+DOOY
	 4vgrWmfbkM3d2Z6bYYt0OEJ/pPtKAU77+KlEdOIqw5T1x1FWo3on47H4KVPavM+yn9+R3
	 il9HCa7/jUo5pqEUnbP6f7u+vd86agCvsl0PJ7KM48unttqYOPPHLToJAvHVA14pxP2jZ
	 U0D4Ll2DRXLl5/s5EYILCCN6Tg7eYPBkeLFWiljdmrCxowDqFF8vzbKauKRP/Hjby8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Naw0QdjAI9WcE/R50routML9jGZs4w+R0GWN9zXD4no=;
	b=3GvlSyU6iQKLl5eku8fOBlLqqAsMpaoFaCLbsPiUVpfEP83PNpTlbhuKwbNMk9EA30it
	 tq2M/aaQelGsqqGxEhhNb33gEBo5pAmBGFEud5OBU7guR1imPY6hwubDIDJqFZre2ofVG
	 AkNyVnEMBpO11/PsuiFC4E3Xup/BIj0J4+zN7s/IhMHdtFyjmHKS27CkF58P+NTkzsZhS
	 IlYvZA6wZh/imqzYnap49Ms0mc37dt1nfN3DvW2VLJNuPf2iZv6fJSsWJyggdALMrkdsu
	 B+FM78NMYj/BvTJj9/CC2gKK450NMhfneEcFji9YrXjl3iReSiHg5vVCZJ5D3wzw/LQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQ6fpzXZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64132606A31D
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 00:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64132606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQ6fpzXZ
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5be4fea434bso1676952e87.1
        for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 16:39:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797381551; cv=none;
        d=google.com; s=arc-20260327;
        b=leLKCAnPJE8TkaLcbIpuIvm3uwO/QLSNw7SAtjb2Nfg7TsIqUjCAmz45jlXwsrN5CH
         nbgPB5fQxfHeBrM6MprPbHthUut1LQS+W8/PgFo47J6VimZOSJUCK3s2LB1DLS+ffTp4
         qzNBYY6f2+GHmDqpRHCMFAAoIj0P9BYqBEPY+AypIQ/x67KFteKBaL+kG5BamntjqIq9
         PfwknNcrne5JAOz9iCIDW+ln3+jMEKf6nXp1bAc4zMf0DVTSsBGurdwKYnio+Rs7NDYz
         BYJT6+3msIF+tBWCg/Ywq74lJcHCcGmiX3MzP6zSN2EjrbPxlC2vhVdEi+VTCeUsEx7d
         Rwxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Naw0QdjAI9WcE/R50routML9jGZs4w+R0GWN9zXD4no=;
        fh=gUf4FtIuil80aP9H1EEVEyKX0vy8OtMpcS8k6fNiUYs=;
        b=DeFadS2jn1EqSZA97BiJDwypjOESbZcYfX8w+KZ6wgz4j0FiUUvK0wjR4KHuLXu2xz
         TB+7vag2sPL+zW9FlP18yGa8LvfXlpFOC7tRF8n4csGbZSZaZGk6XXiuTKIopiF1KLnJ
         ivVw0boeD2mfFwj1SolNatjG8KxFxSMdsDshio37A3xNhJqaGhUhQJQkZV4zlnPVGpOE
         bgK7NJGO1JJ3OL7bKldMmpbP44VJC+L4tUfd/hTK87KmqBmgjLZK1RCCfFTjc1BGmD04
         yjOfBV25qDYHEg6mAQekW8k3t0/WkE/inrGDKjPRTRMdmPAZRUrLOEIWJUUDHKmQydah
         wO5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797381551; x=1797986351; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Naw0QdjAI9WcE/R50routML9jGZs4w+R0GWN9zXD4no=;
        b=wQ6fpzXZ3HeujNHwozZPcjioQFPpEAt9hghKst2ZK+PoBXVGaAkCxXysCsRJZP66Ro
         HE1bU9X3dUEgsau1A2IsIaEp++a01KFe1JZFYrEii6R/UuBp0kxYK+q9sCckBfNFOeev
         A/iuodjDzQqlqScYPJVbI0a5aW2Sv/t7mwgXwJoZ4t78oUMn9VGG4MzSyEAQU/abpda9
         VrplTeGfxOqZwPRtN2k/89kfW060XN2LooQGwtY+pIh2tocXD3Nx3ztDSI7qyWPKMZkd
         de6kH97sL/jA3PY2K7lI+btISg0/QrGUUSvJdpv3iPkuSQ7i2stVfk7E1ESKbzcSRadZ
         /yeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797381551; x=1797986351;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Naw0QdjAI9WcE/R50routML9jGZs4w+R0GWN9zXD4no=;
        b=S54iTe5tUoy1heawrYRI9CXKi1MBTO6ISXn28UM92y0y3y1s3HIphQY47MXcte8lwv
         daFYhjDevBXu9iJtDzUkJfX0RSif2Zw+6sKlijYUI6iX6lid6/nCHsPjQ1fDH4DL/VXG
         7kvvcLPDVeXIFzJKMw+gwgnH7EvTymFiPvIA57e64AhjCMTYu/n6LwpwyLXUQ4D/Nk2M
         mLKJjNXfAdqrpqall18mQ7gqrwvWiAYT043OnqewKaZbEHg2Y9/PA0QyBMpfLZO3qr8M
         m+EkxFcG0dbxXydCFF0mA7OB7c8KE9ggnqRDlryQv0CNrv7J1+wvSmOUSsM5s1t3frWm
         htyQ==
X-Forwarded-Encrypted: i=1; AL+hErHkmVOIR8LTtToMP5NlvNESdrg4F3xA6WVaJv+R8H7U6KQnV0EhMRe4UhqkN3rW29YHnIU6JowruNyTnL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFc+FHJK/b0mgqEYnHWtwnqIMW5M3/MlDZHhBAx5m3z1F1Ctykm
	HhCPiUJZ2xPXakYRsrZGOcNPZI76dWxpU1ofrM/O8nQwu1JcNcvkahaXYU/7jkzWojYrfISBH32
	aLH6kLElNikC4xZArbtyM6W2FUWTrDxE=
X-Gm-Gg: AZFdTZeDUIeWLMWjDXb5ysH3Tg/8XTVw/CRdKpiyzh1CrBxSPNURZg4PT7/AWSpExGe
	7dx0ssX4AUYpkRN5mJsHeVsx6NJk3WE25AfBDlp10f04auwDncVymGCxJa5v6pZGRxIBdN147cq
	ENL15fCrCh4yVJ2ndXf4n7SCevWpoZUJSmcwF9xvY75CNLQ0cE6jVjAnycGq5ZztoL9NeZRUtKx
	mR2LkkGeEEJRDOiVwjjNA7xe4AMNX15h6SRZdbQPXzgprZhdts7+Ds+jIYZvAVW44x87ZTYvr8P
	o2cXXvgQb0d5sxXJigXfe/e/UO33EutY82eo+B9Tg+q1ehdI6YAz8pCJ7yNrDq6uaJg8ZooQNqT
	ssx/0QzglmQxAmz8BPlGiwYST9dhaCtHMrD/sRTNBhkjfRaqhXXll6xHTOA==
X-Received: by 2002:a05:6512:4010:b0:5c3:a38e:cafb with SMTP id
 2adb3069b0e04-5c54dd50258mr103968e87.40.1797381551252; Tue, 15 Dec 2026
 16:39:11 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
 <CAO9r8zP77ff9HRTCQw=n-Va=VhVK+2HsMGA=ZZ8-MeWN-tvsFw@mail.gmail.com>
 <CACpmpoeM0rzM4afEoJJAHdyuR6hZYzZtUASdSnVR8AvqcA3L0w@mail.gmail.com> <CAO9r8zPvOOobA-t3WRKTqi2oa=LAusUrShm5OuM5HUg-45cPNA@mail.gmail.com>
In-Reply-To: <CAO9r8zPvOOobA-t3WRKTqi2oa=LAusUrShm5OuM5HUg-45cPNA@mail.gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Tue, 15 Dec 2026 16:38:53 -0800
X-Gm-Features: Aa3M54ruv5djXACcZURNUDjKVZHwvZng43FN41VUWykC0bpr3XhUW5LCzFsRHOQ
Message-ID: <CACpmpoduz6hh-RH0VPdX7U=5sZZ3ZMv54UfnL1_8XZ4=Ls8rmA@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 12:31=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wro=
te:
>
> On Tue, Dec 15, 2026 at 12:24=E2=80=AFPM Kanchana P. Sridhar
> <kanchanapsridhar2026@gmail.com> wrote:
> >
> > On Tue, Dec 15, 2026 at 11:26=E2=80=AFAM Yosry Ahmed <yosry@kernel.org>=
 wrote:
> > >
> > > On Tue, Dec 15, 2026 at 12:42=E2=80=AFAM Kanchana P. Sridhar
> > > <kanchanapsridhar2026@gmail.com> wrote:
> > > >
> > > >
> > > > v7: Batched zswap_store() framework with compression batching
> > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > >
> > > In case it wasn't clear, my NACK still stands, and will remain
> > > standing until the feedback I have given in previous versions is
> > > properly addressed. Sending a new version after a NACK without a
> > > response or any attempt to actually address it is.. a choice.
> >
> > Hi Yosry,
> >
> > I have addressed all your comments, and Sashiko's. Please see the
> > "Changes since v6" section of v7. I have posted incremental data on
> > patches 3, 4, and 10 to clearly quantify the gains with the Silesia
> > dataset, where there is no ambiguity wrt zsmalloc page locality
> > because Silesia is an industry standard compression dataset.
> >
> > I realize you have objected to zswap_compress() batching that I have
> > included in the latter half of v7. However, I urge you to take a look
> > at incremental data on batch compression gains in zswap_store()
> > latency posted in patch 10 and reconsider.
> >
> > I hope we can agree that the data should guide your decision on Ack/Nac=
k.
> >
> > Thanks for providing the folio_memcg_zswap_writeback_enabled() API.
> > Based on Sashiko's suggestions, some of your other feedback was either
> > directly addressed, or covered/obviated by the v7 changes.
> >
> > Benchmarking data:
> >
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >     usemem30 with Silesia, ZSTD, PMD folios, 100% over-commit
> >                 Average across 10 iterations
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >                     mm-unstable            p3           p4
> > p6          p10    Gain
> >                      12-12-2026
> >                   v7
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >  Workload metrics:
> >  -----------------
> >  Sys time (sec)       3,737.9983   3,725.2198   3,731.5372
> > 3,710.4901   3,698.1512   -1.07%
> >  CoV Sys time              0.85%        0.85%        0.63%
> > 0.69%        0.67%
> >  Throughput (KB/s)        63,311       63,329       63,260
> > 63,705       63,815   +0.80%
> >  CoV Throughput            0.99%        0.88%        0.71%
> > 0.86%        0.80%
>
> The throughput improvement is within the noise, and the sys time
> reduction is barely beyond the noise. Please drop compression batching
> from the series. We can always revisit later, I really do not
> understand the logic behind insisting on keeping the changes together.

The rationale is simple: compression batching improves latency at
scale, under 100% over-commit.

The zswap_store() latency improvements for PMD/order-0 folios are
consistent: they are *not* noise.

The workload level Sys time and throughput metrics improvements are
consistent, they are *not* noise.

With a Sys time savings of 1.07% and throughput improvement of 0.8%
across 30 processes, allocating 180G under a 90G cgroup limit, these
kinds of metrics improvements should allow a CSP to increase their
over-commit without compromising performance -- IOW save ~4% memory.

You should also keep in mind this is with the Silesia compression
dataset: so I expect this savings to be a lower bound.

When this batching implementation of zswap_compress() is used to
reclaim a batch of folios from shrink_folio_list() -- I am working on
re-submitting this RFC -- this very same compression batching
infrastructure will likely give you ~double-digit latency improvements
with ZSTD.

Please see these improvements in workload metrics, baseline vs. v7,
across 10 runs -- there is no one-off outlier. There is a clear,
significant improvement in Sys time measured in *seconds*:

Baseline mm-unstable 12-12-2026:
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D

---------------------------------------------------------------------------=
-
[+] Starting benchmark suite: 10 runs of Usemem with Silesia Dataset
(Limit: 90G).
---------------------------------------------------------------------------=
-
[Run  1/10] Sys Time: 3767.160s
[Run  2/10] Sys Time: 3750.610s
[Run  3/10] Sys Time: 3689.163s
[Run  4/10] Sys Time: 3788.519s
[Run  5/10] Sys Time: 3732.073s
[Run  6/10] Sys Time: 3684.668s
[Run  7/10] Sys Time: 3740.717s
[Run  8/10] Sys Time: 3734.687s
[Run  9/10] Sys Time: 3742.932s
[Run 10/10] Sys Time: 3749.454s
---------------------------------------------------------------------------=
-

v7 zswap compression batching:
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D

---------------------------------------------------------------------------=
-
[+] Starting benchmark suite: 10 runs of Usemem with Silesia Dataset
(Limit: 90G).
---------------------------------------------------------------------------=
-
[Run  1/10] Sys Time: 3691.082s
[Run  2/10] Sys Time: 3694.933s
[Run  3/10] Sys Time: 3692.055s
[Run  4/10] Sys Time: 3693.599s
[Run  5/10] Sys Time: 3686.343s
[Run  6/10] Sys Time: 3694.257s
[Run  7/10] Sys Time: 3686.683s
[Run  8/10] Sys Time: 3691.270s
[Run  9/10] Sys Time: 3683.479s
[Run 10/10] Sys Time: 3767.811s
---------------------------------------------------------------------------=
-

>
> Same goes for other parts of the series that I mentioned dropping
> before, like the tree manipulation refactoring.

Same rationale: there is a latency improvement when combined with
compression batching. I verified this without/with patch 5, data is
posted in the commit log.
It is possible there is better object code alignment that contributes
to this. As I've observed, the focused working set and simd
architecture could be resulting in smaller stack sizes of the batched
and refactored functions.

My point is: these kinds of latency improvements at scale, under 100%
over-commit with the Silesia compression data corpus don't come
easily: the improvements are definitely not noise and I have proved
this with bpftrace of zswap_store() for large and 4K folios, and with
Sys time/throughput at the workload level, through 10 consecutive
runs.

The infrastructure being created through compression batching will
help build upon these gains, with vmscan reclaim batching, to begin
with.

Thanks,
Kanchana
