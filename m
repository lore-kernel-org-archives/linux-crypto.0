Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366665;
	b=acS3e3xXJ8Yl2IP2N+mpPDUF3RxNwlPQNm8v0lMqWGHlKVG8gqgiPHaUAhWqAfwoAjQG
	 k11N/MNEyMkpCB5pn/NJ1scPwBEW0hqvwRTjgNegXutQ40ZydTPeZOvZoAShgMogH7Apl
	 HorboV77prz76YD08m+r0pjX6bTqU/MLzjD/5D4dwUKTA86/Zb9HCg4V8sSR2Fh+hm+CT
	 7yjqY+V6O0bDnjdwvr54p5qCB/LqReY7vxMBK3GnVP82J0jclufEx0WXALD86ZAzUhsxm
	 GWZjkam+o9/C7oOq8ZCN6Q50+n2VQpQVuzlIAjlOoc9gYElPEWtvKsOnhMkwt2i11Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366665;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mBV67Z6ehc2REtV4FCuNXMhCDzS9CeFHXaGL9ybT4GI=;
	b=ZCvI6Ve6WTaIA2e8M+FTOfg/OUbnwo8KPzN0t54GMuEerHubujn7sEroQsSuu3Sud3rE
	 nf6ZUWgcYOXXWKK5jXXfBUAhTlWhHQbqrDw+W61InsRPvKz9XngBR63pL0K1dBuFxOCWw
	 lSjnx9s9g757na8nxw/hMF2NcKh3BlJX+zF7itMXIupe6bhOGces5/0riN97CSrWzeolI
	 IA5O2PTytUGtEFJKQNka9J71IcQPDL5OAScerpBw5Ygj3owYu37lyDGdUsiXoqyExLDih
	 Vq7zYHjEMNtRd9HKJQM00Gmln47UiyIZXUKznrWSSSJWLvys41OfmszeDzuA5LOF7xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BoTWgzby;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85318606A321
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 20:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BoTWgzby
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40C8F1F0156D
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 20:31:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366665;
	bh=mBV67Z6ehc2REtV4FCuNXMhCDzS9CeFHXaGL9ybT4GI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BoTWgzbyO3XpjlZ+FYzN0/n/E6SKeJJzJi4VrD+pfLkwfLHdDdf/lUIyKKc3VfwsH
	 ifbNOZqK6rWu9hNJeyEjFqjE3Vm2F1xLlks6Hc5WfQL/LD0a4iWhRrlKIq7XBJtfBc
	 Kc/SPckuQfLzjiE+QXX386E/j8m7+v2w6cb3W0PpqleMn6bkr9DQtPVIsFQI6iI29w
	 bL6SJJ2rVuN03BtnA0Dma2G8KNoEninSsepLLgG4WMWF9zHNQlY2NVVMcdHW2c0Aey
	 1b2ZABZGaxTNei63pGX0ySdu+rZoaUkxo1Bi8sD2RViflTJtdFHzvnKwb9cU70RGoM
	 sAZFSAUM4w2yQ==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55abbe80d3so41752866b.3
        for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 12:31:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHStxwQsk6h8Mkzdmu07S82HLcrc3Po1ZVwoSi5DQhiIHV9iPicSOy0V4ZUR4yhg4Zn38Ht0PGixpWsKm4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGENGYwLVD6gLn+zCiLQFThvxf2dfdHxFjepJz5YEw0xPFmHzl6
	NYfx97AIjzAr0bptp0PzmkaNI34yETSQA/J8iMy9v/1z6hdVmYZJBq+LDduPOTVPslPWwKMEKmm
	lsIRMqbrIa3e5NHfjgZ0lDhl1jdv4VLs=
X-Received: by 2002:a17:907:72d4:b0:c52:1b7a:5e5a with SMTP id
 a640c23a62f3a-c566e264ec3mr74056066b.5.1797366664117; Tue, 15 Dec 2026
 12:31:04 -0800 (PST)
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
 <CAO9r8zP77ff9HRTCQw=n-Va=VhVK+2HsMGA=ZZ8-MeWN-tvsFw@mail.gmail.com> <CACpmpoeM0rzM4afEoJJAHdyuR6hZYzZtUASdSnVR8AvqcA3L0w@mail.gmail.com>
In-Reply-To: <CACpmpoeM0rzM4afEoJJAHdyuR6hZYzZtUASdSnVR8AvqcA3L0w@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 15 Dec 2026 12:30:51 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPvOOobA-t3WRKTqi2oa=LAusUrShm5OuM5HUg-45cPNA@mail.gmail.com>
X-Gm-Features: Aa3M54qUeVPSGEESNe_wmma6RTZ_zCt36zxa60kr_NgBTfK1k40UPbvPbjijto4
Message-ID: <CAO9r8zPvOOobA-t3WRKTqi2oa=LAusUrShm5OuM5HUg-45cPNA@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 12:24=E2=80=AFPM Kanchana P. Sridhar
<kanchanapsridhar2026@gmail.com> wrote:
>
> On Tue, Dec 15, 2026 at 11:26=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> w=
rote:
> >
> > On Tue, Dec 15, 2026 at 12:42=E2=80=AFAM Kanchana P. Sridhar
> > <kanchanapsridhar2026@gmail.com> wrote:
> > >
> > >
> > > v7: Batched zswap_store() framework with compression batching
> > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > In case it wasn't clear, my NACK still stands, and will remain
> > standing until the feedback I have given in previous versions is
> > properly addressed. Sending a new version after a NACK without a
> > response or any attempt to actually address it is.. a choice.
>
> Hi Yosry,
>
> I have addressed all your comments, and Sashiko's. Please see the
> "Changes since v6" section of v7. I have posted incremental data on
> patches 3, 4, and 10 to clearly quantify the gains with the Silesia
> dataset, where there is no ambiguity wrt zsmalloc page locality
> because Silesia is an industry standard compression dataset.
>
> I realize you have objected to zswap_compress() batching that I have
> included in the latter half of v7. However, I urge you to take a look
> at incremental data on batch compression gains in zswap_store()
> latency posted in patch 10 and reconsider.
>
> I hope we can agree that the data should guide your decision on Ack/Nack.
>
> Thanks for providing the folio_memcg_zswap_writeback_enabled() API.
> Based on Sashiko's suggestions, some of your other feedback was either
> directly addressed, or covered/obviated by the v7 changes.
>
> Benchmarking data:
>
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>     usemem30 with Silesia, ZSTD, PMD folios, 100% over-commit
>                 Average across 10 iterations
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>                     mm-unstable            p3           p4
> p6          p10    Gain
>                      12-12-2026
>                   v7
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>  Workload metrics:
>  -----------------
>  Sys time (sec)       3,737.9983   3,725.2198   3,731.5372
> 3,710.4901   3,698.1512   -1.07%
>  CoV Sys time              0.85%        0.85%        0.63%
> 0.69%        0.67%
>  Throughput (KB/s)        63,311       63,329       63,260
> 63,705       63,815   +0.80%
>  CoV Throughput            0.99%        0.88%        0.71%
> 0.86%        0.80%

The throughput improvement is within the noise, and the sys time
reduction is barely beyond the noise. Please drop compression batching
from the series. We can always revisit later, I really do not
understand the logic behind insisting on keeping the changes together.

Same goes for other parts of the series that I mentioned dropping
before, like the tree manipulation refactoring.
