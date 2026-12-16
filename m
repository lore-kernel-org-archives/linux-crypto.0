Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452363;
	b=QiEb/saHOU1QGpTS2Ei8nhCgRnaKLhyyx09bWaa9OBsZHoYRPDw5nXWPPjSEP4N5yPPQ
	 jiCSMNxmj86JrnObZtPLDs0l9rKNFtSjs5yTXQ9bD3zPt8o/7X8LBDVZqibYTw/BksApL
	 YN6A9qHPMbmVetCi1V/MojFCybTa3fXcKwFH5cPY6mGL2bvwtUHQiVSeNvZ+nE3AGNeq3
	 3D9Qr0cOK0HyRX6dEvBjNxE4cq1Ag5M2c2vUaoZVDi2MaWEr5QuMJbAg8k6AMRfyBj4rm
	 a6lYxmGA5OgtWRfFdaCeKWCSMIej/7TcRDoOFg+kErpCBG4Zx4IABzPMWYPwXIQ5OAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452363;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-MBO-RS-ID:X-MBO-RS-META;
	bh=btZRYj4meQVsyigoMWPsEgnHPpDOec5nS/JDD5Q7lCw=;
	b=LV/HpQffLKEjvLvopLm4x/J/yIgejhNMN3N7I1eiTtDVxsMgKDjJWvFjrmLIEr8fFWer
	 d/DEws4NcaUvTKb+NJbD01EJhnnWjvElFD6tGvSG0YANofio/qUsrCAJ6oIZJNuJq/lf4
	 SlNAOgD4+KmIZ9SvVolRAmLbHrYsH743zLQGdeENIc1smWIBaxh20oay/E8WMHg+jMmv0
	 hTLX9VH3KARdRx3PKjrbhQts6L2YS6ZIrNEisE9qKqdIYrVnKqVzQ1ThM58C/+RDIhLea
	 fRYqJoFZkKnqwoeZpsiaa40RNPchXIbe5ujZskhz13BQIJ2mTF/T0mY/q69F5KVQQcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=jop2I6O1;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F89606A695
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 20:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98F89606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=jop2I6O1
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jqQHW1nXCz8swR;
	Wed, 16 Dec 2026 21:19:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797452359;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=btZRYj4meQVsyigoMWPsEgnHPpDOec5nS/JDD5Q7lCw=;
	b=jop2I6O1sQs8bOdjDId7QEhzjEzSHfhynSRi9efZGiVUqPgfC7Tk/hC5Apyzuj1lerFcY7
	23GU8ezOwNz2yrUp/1DvGs7Eo39M62JvozWqn/yXRtmC6Q8L/JF6k8J7eFalel3SN3CpRo
	XL28hAEI2lMeHq0M6Ykq28y78ixED8RqfBEtisSCrBdlmEvXpwPBDMgo1bkUJPL3xvmYYi
	ahJSm+FpVfIG5B0lYMh8QBjFZ79kDqE53+poJ2hdMofU/zS/D9CCvbOwJvTanJxtyYeq5f
	rW0FXgihUIITn3Re/InfbToJcD6Wu7FkEFacfdNSbwjXoyeUHboG9VPP9mH1FA==
Date: Wed, 16 Dec 2026 21:19:16 +0100
From: Lukas Beckmann <lbckmnn@mailbox.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>, linux-crypto@vger.kernel.org,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-rt-devel@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH 0/2] lib/crypto: x86/sha2: Limit FPU sections to 4 KiB
Message-ID: <ayLyRL5HNlMXFzGn@lukas-arch>
References: <20261213-b4-x86-sha-fpu-chunking-v1-0-2e5de73b7e92@mailbox.org>
 <20261213184619.GA2106@sol>
 <ax-nJgz1ks7sE82U@lukas-arch>
 <20261215045227.GD2830@sol>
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
In-Reply-To: <20261215045227.GD2830@sol>
X-MBO-RS-ID: 00efc03cd4034dd5454
X-MBO-RS-META: htxwduedaysutatfz7i5y4npfdq79w1z

On Mon, Dec 14, 2026 at 08:52:27PM -0800, Eric Biggers wrote:
> I'll just apply these patches as-is for now.  The overhead of a
> kernel_fpu_end/begin pair is low relative to 4 KiB even with SHA-NI.  So
> these patches are good enough for SHA-{256,512}.  I'd be more concerned
> about adopting the 4 KiB limit for 10-80 GB/s algorithms like CRCs.
> 
> Also, taking a closer look at what preemptible kernel-mode FPU on x86
> might involve, it seems quite unlikely to come anytime soon.  The state
> is up to 2.6 KB with AVX-512, so x86 can't "just" store a copy of it on
> the stack for the registers to be saved in if the task is preempted,
> like arm64 does.  Extending task_struct by 2.6 KB just for this would be
> very questionable.  That would leave some quite complex and likely still
> unreliable alternatives.
> 
> A trick that the arm64 code used to use (before it became properly
> preemptible) was to have the assembly code check occasionally if
> TIF_NEED_RESCHED was set, then exit early.  It's possible, but it adds
> complexity in every assembly function and it's hard to ensure it gets
> tested properly.
> 
> Anyway, I applied both patches to libcrypto-next.
> 
> - Eric

Alright, thanks!

I noticed that you also added yielding to CRC, so I searched with an LLM
for similar cases. SHA1 and SM3 are currently unbounded.

However, I could not find a "realistic" call path which passes large
data as with SHA2.

Do you want patches for these as well for consistency? 

Thanks Lukas

