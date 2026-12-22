Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975448;
	b=L49v4gcjUrgrNb6wZc0MsdilwBD2VZtaWjk1rK2jV6HvqBRNL1rXdaMYJHJEAWKcd7K2
	 eewVtAXtXmMp8zWAEwdvKpOEAlFqiXzsnFsLJeAcgt4mANik1i+HXaQ5wFIpwbJZ5N4zm
	 RTtrKQw4/FQH5IYmcOmE6uSfzg0ss6JaUGl2YmKLnVlwLmY1oql/q1u1fM7fveX+OmA1z
	 oe5Tk5t4vq8041mAg888mDvyTufVqT9zn3+K4vvNOwpYFZTrW7ewfG1gXW8HofwAzV82h
	 N3VZdsLfOobiB8wIXuuKDFhnyiEzG/EfdI17XXNT5AY5886MJnlOcXnHj3rkzhi/c4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975448;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=M9pBVtZH1wPPtQNbn4kjegvLcKOkZHKZduQjmUTRqa8=;
	b=WIekDazKhttiqE+jP2UQd+lyJ7iJ8x28Ju6vGKS4Vit/XT0Ic2I8vxaGW5eMZr1ikPtb
	 QqrEcLhPGIKseEmFSy+/PAOKKDcZlBNvt6qSmTk0oWO+TvDCTMNTVtdVXWyomOFyiLbtm
	 QEt9NcKPs1MKs3RCHvjvP76CbG/+MHmeRxI5AUWYu7/ZQFeKo9xI9SjY89+E43XPYTeMR
	 zxXOMGrq5wqc4vw5Lk+cjbwTJT71EySl00pX79TYLp0puY2JrNygpodPE6kv7OP3Xhhdg
	 drdf+7EKwY9kh/srPlMuWHqamtMg9p8fUGPzZ1aphe5nYy8xolSJpQeCvWjgLW+GKrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="krzu1/Eg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01592606A334
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 21:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krzu1/Eg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93FC51F000DA
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 21:37:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797975447;
	bh=M9pBVtZH1wPPtQNbn4kjegvLcKOkZHKZduQjmUTRqa8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=krzu1/Eguez27MjbCrTroa4VLPDTPJZ8G9YwWeMyzXUWw+nghaTioTaHWXgI3inkP
	 EabnLofzMHwZKOCMcAbkG5GRkP5AaE2W7jD+mgEyrynAu1XEmKvkcOGD9b4o1/yVAN
	 O0K40CW3j0avwRGBYMlp85f5CrY/+6HNmq1wlOjzCAG3aUZd4cyaKORedcfFUD908P
	 7HX9B/1KX56VKv7IOcQn0CIRUvmm7U1hlAWFqjFXc8c4M688B7Y4ZUOLrwYtnal7Gx
	 GxtpClr0gFXA7Mgfwzq3hCASmVJ7V6IHXkCudvY0Vn12og7aunwVXHjJDp8wVxu2nI
	 WNOJq9X8EojwA==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c559930c761so158008666b.2
        for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 13:37:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHDSUhLSJBPafChbmVhryRw1meBGAJk4jkKqKvATUC10o7h95RPZtUDuLduh8qSKCDInqKpok92IVzOtG0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEqdomxkiuHGBwxsl5ifF3ri8dCi5cmpYYyc8FB/BZWLJ5SMxJ
	CLPeGe+aC9qUZWOqZ2R4z9mw7j9bawyyxPGw1fXldJps8paEGQaExXz7+yqHlJ5tRlCu5fd13H9
	bb2UeDG/zqjB+1hX9+d9LdU2oTym6cVM=
X-Received: by 2002:a17:907:9611:b0:c59:bf78:7048 with SMTP id
 a640c23a62f3a-c59ea960f85mr222072066b.48.1797975446587; Tue, 22 Dec 2026
 13:37:26 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <ayq3lrKLGJKSF6eq@google.com> <CACpmpofnM+VO8U6XbusUmezbbW7hi4Qz1TQnmTGPMbu1OTpRrw@mail.gmail.com>
 <CACpmpof3GSNBFZm03wOGsPh16cspDrTmqq1tt0XNgiC+Cf-EAA@mail.gmail.com>
 <CAO9r8zPnMrOodssRw2vw6DLW5R1S6sKOxan3g-ms3SOR=fEXyg@mail.gmail.com> <CACpmpoewrx1gjBJCJXk9-cYCuuUAZhKKcz_qGAzX3D6NaQ6ODA@mail.gmail.com>
In-Reply-To: <CACpmpoewrx1gjBJCJXk9-cYCuuUAZhKKcz_qGAzX3D6NaQ6ODA@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 22 Dec 2026 13:37:13 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMAvxY50wEv9BRNGvTS6-+izXtA1DxVRE3LJKPrc5_xrA@mail.gmail.com>
X-Gm-Features: Aa3M54psJbrnhnmNYQ_AJqOt6KvauK_TzzBQEw9mACfPPb30xBkbexrJCtOZP94
Message-ID: <CAO9r8zMAvxY50wEv9BRNGvTS6-+izXtA1DxVRE3LJKPrc5_xrA@mail.gmail.com>
Subject: Re: [PATCH v8 00/10] Batched zswap_store() framework with compression batching
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org
Content-Type: text/plain; charset="UTF-8"

> > > > Hi Yosry,
> > > >
> > > > Thanks for sharing this. A quick observation: there is a significant
> > > > slowdown in base metrics, as compared to what I see. Are you fixing
> > > > the CPU frequency, if so, can you share the frequency at which the
> > > > cores are running?
> >
> > CPU frequency was not fixed. I am not sure I have access to change CPU
> > frequency on the host, it appears to be firmware-managed. I am not
> > sure if fixing CPU frequency would be representative of real setups.
>
> That explains it. For performance benchmarking, the gold standard** is
> to do all the following to generate reliable apples-to-apples data
> comparisons

I don't think people usually do this for performance tests, at least
not people sending patches to MM, but I might be wrong. I also don't
have more time to spend on this. I did reproduce (minor) improvements
in sys time with your series, but they came from patch 2. I don't
expect this to be different with CPU frequency fixing.

I won't discuss this any further. Drop patches 5-8 if you want to make
progress here.
