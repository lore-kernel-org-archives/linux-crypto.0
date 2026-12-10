Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928969;
	b=20ZY1h4d00xqXPrZ1i7x74kxvO3NrTD9HwlUChCxNXZEei5L/XtMBtGXRGtCZRvvCNpL
	 maM0YGPbofBkhHwQbD8ZafKMdUhTcmJwi1MRbgW1WVJqNFvIPGIdnK7vSA8P+Xcq39z0e
	 JBfLeEXoBfwK7BRhK7r7R/b5LC9TSaHf7EGZTJaEyxB8bxPji43fJY+PDX+FrL8Q/p0JB
	 d/NsTdiqQG2Fnx8it6okpsDwWn5+dICu/6C6C1pkDOpBnuQE1JUygVLbMZfficyvgvYMA
	 xT1qskRwlvfNCQjNamtVRoqRbhpAJum6LtwJCb+jxnbZS/9YZgXbcv7CLIYWmr/vKuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928969;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=h5C6cepAoioTQgBGcxLAqpEkKzZJ6dAw9Sm5aLIaVZA=;
	b=ivPh7R7RinRWVgD+Ek71z0lyouN/ay4DaEi+gImc3v2TdpYvAHb0btbadxgH/nY0+teC
	 r/mZswG19pgspYvG+UTjQlHNr8O7chjQXn51F6Bwe3sSHaqkI6mvXw8fCGmYZbSYOBU8M
	 c5B02f6fbY6Irb1KG0/sPuBlUBgjl89MmYoOBwRzzY5UaFM26qkYTr0XmyXzKfQkbOd31
	 WgCheQD/RSX01WOcFFAWCcUULnSt3Tw30/8lZ10i6ug7yGgn/V/nfZzaVUcvpUkQyhrgy
	 aMHcEdlIP2CWURZp/kWutQjpK20rWYkXfrm7x0sWPyKc76kBcadoIVt9Rqr+PSW5P2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WGx95iG2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79831606A31A
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 18:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WGx95iG2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CC9E1F0092B;
	Thu, 10 Dec 2026 18:56:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928969;
	bh=h5C6cepAoioTQgBGcxLAqpEkKzZJ6dAw9Sm5aLIaVZA=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=WGx95iG2xW47mwmzxGFRaJWT0jc81ohJRy5uLZFKAd9mApcBgmLgNFHlpKnDBWIv6
	 BosE+9xnlPmiF7qe0DJKtG7Grylnizp3reLvbIX2uU5lytN5TI8VZhrB4cEF+D4iVd
	 VJW/pNcR50CPJKXkJH/QTBRSvehimL+9K+/7ORb0xrW0KhzrGE5lym/HpLV5eItSRI
	 oE3BB6uxY3ST7Dr8e8aopwvRrHeFvJi/C/ezJQ9sOIo6gTPHWVBNimYzrV+lQdM+7O
	 lADezn71QSINZZsDWW2uzuE1nlcJmyUQsE5FXjx9mM+h8v3RDoXqzRyvgJ1Inlo8Nl
	 3Lv8xUYut9klQ==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 804B1198003A;
	Thu, 10 Dec 2026 13:56:06 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Thu, 10 Dec 2026 13:56:06 -0500
X-ME-Sender: <xms:wvUaa13p2klp4aUFHRhP7ZrSBun3ZgOkTGsvLzWZB3lNo3MyCzzD5Q>
    <xme:wvUaa26-KcNi4orvYdeaKamW7W5v1qYPRxsvySRvA1PaN9u90C7zMflZCo5EZFDAE
    QgUQwOAbpVe0loVntjtzvbgK67rFrsKt63YtAShbIOl72a8IozJgIQC>
X-ME-Proxy-Cause: dmFkZTGj2DHkYO4VyAaH4rQ9V1PoSIFz2/1mMZcnjca6MTPGoreTRXp0yeoWGWoDYxRumD
    RumRmvsHVd7MEOyUw9X0s7JnkLTOseMQbzeXVDX86yv/rxtHArRqkFER6adMiUPSpMwH1q
    Rv4gp/yl4H0JaeJXLE4X1p9PRIa76WBm0ukug7B5XSGQaWVbLismG5Y67tUd3KsdSaV284
    NG68K47Qlz6FTytpJ60OqGi5E1jJ6/zdcVajEHbOq4wpQzNBvxP6yo3ib80Qdi5s8bfWBm
    zIQM8dh1rko3R2F4JGBEVNzNLf5x2HXcaCYICHTtx9/K+RMK1NhDlJmgtk+k8seKjY5FLT
    QPQ62ErxunqpxSZCeqkoebLx0ulSfoHA9Z72mhioJjF0pLtBQVTcXkftSnBlBDNod1MmK0
    dB3m+KXMzWG+O+vnz+V74CEVj8O/irAeMVzeSviY/5PCCdptX94VSVH/2PyzaW681LzEW8
    hT/isvfFfECozM+1EICaD9r+1wxUx2e3090pFdgEmszMkq0XpwCc3bv4euEukUf6m+nDGw
    QwxVMeqAyEebdjoQeV3ycn5Vcltamp8+filOmFMFxrFSgwUwRW7g/x2jNOJ4Zsk6hW09Z2
    ySUXqDAObKqFSCUswBboouE9Pg2LsPYQrWbsHceL3VD8tyOCGQYkgI8Y7NNQ
X-ME-Proxy: <xmx:xvUaa00z5m4SE8eB0KbsbQHJF94bqhLODJwGd-iwb4DTZ8yd0uJiZw>
    <xmx:xvUaaz_5Zx3OUemPmko0nSHBxHfy1NS9nNTBl_mvfmJ5UZR8RrXPNQ>
    <xmx:xvUaa6fKc6_KxmFDta7Jwd39XBlFfytQu11q9TUNmwHSr98GI2WBGg>
    <xmx:xvUaa_4i9mx7BRe-SMkCyctkzEMzPlEGQgPczDMouqYks4A8ASRyMA>
    <xmx:xvUaa2NzraqoICJRkjtTsYPMdpClrwdU2bui2W5bhso0UcpIhNQxkQXK>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 83730F8009A; Thu, 10 Dec 2026 13:56:02 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:55:42 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Saurabh Singh Sengar" <ssengar@linux.microsoft.com>,
 "Eric Biggers" <ebiggers@kernel.org>
Cc: "Jason A . Donenfeld" <Jason@zx2c4.com>, linux-crypto@vger.kernel.org,
 "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H . Peter Anvin" <hpa@zytor.com>, "Luis Chamberlain" <mcgrof@kernel.org>,
 "Petr Pavlu" <petr.pavlu@suse.com>, "Daniel Gomez" <da.gomez@kernel.org>,
 "Sami Tolvanen" <samitolvanen@google.com>,
 "Aaron Tomlin" <atomlin@atomlin.com>, linux-modules@vger.kernel.org,
 "Peter Zijlstra" <peterz@infradead.org>,
 "Mark Rutland" <mark.rutland@arm.com>, linux-kernel@vger.kernel.org,
 ssengar@microsoft.com, srivatsa@csail.mit.edu, jloeser@linux.microsoft.com
Message-Id: <9e2aa4dc-0bfd-4491-94e9-45b8823352a6@app.fastmail.com>
In-Reply-To: 
 <axrzOgmhllba6ahx@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261210163806.1246348-2-ssengar@linux.microsoft.com>
 <20261210183100.GA1623288@google.com>
 <axrzOgmhllba6ahx@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
Subject: Re: [RFC PATCH] lib/crypto, lib/crc: Select optimized code before SMP bringup
 on x86
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Thu, 10 Dec 2026, at 19:45, Saurabh Singh Sengar wrote:
> On Thu, Dec 10, 2026 at 06:31:00PM +0000, Eric Biggers wrote:
>> On Thu, Dec 10, 2026 at 08:38:07AM -0800, Saurabh Sengar wrote:
>> > The CRC and crypto library initcalls enable static keys and update
>> > static calls according to the CPU features. As subsys_initcall()s they
>> > run after the secondary CPUs are up, and on x86 each of these updates
>> > does up to three broadcast IPIs to synchronize all CPUs.
>> > 
>> > On a 640 vCPU Hyper-V guest (AMD EPYC 9965) that is about 170
>> > broadcasts, and the library initcalls take about 250ms in total:
>> > 
>> >   sha256_mod_init()        41ms
>> >   sha1_mod_init()          37ms
>> >   sha512_mod_init()        35ms
>> >   crc32_mod_init()         24ms
>> >   crc64_mod_init()         24ms
>> >   aes_mod_init()           21ms
>> >   chacha_mod_init()        18ms
>> >   gf128hash_mod_init()     17ms
>> >   crc_t10dif_mod_init()    12ms
>> >   poly1305_mod_init()      12ms
>> >   blake2s_mod_init()        9ms
>> > 
>> > On x86 the boot CPU's features are known once arch_cpu_finalize_init()
>> > has run, and the alternatives are already applied based on them before
>> > the secondary CPUs are started. So these initcalls can also run before
>> > SMP bringup, when code patching only has to synchronize the boot CPU.
>> > The x86 perf code already updates static calls from an early_initcall().
>> > 
>> > Add cpu_feature_initcall(), which is an early_initcall() if the
>> > architecture selects ARCH_HAS_EARLY_CPU_FEATURES, and a
>> > subsys_initcall() otherwise. So nothing changes for modules or for
>> > other architectures. Select it on x86 and use it for the lib/crypto
>> > and lib/crc initcalls that select optimized code. The ML-DSA initcall
>> > only runs the FIPS self-test, so it stays a subsys_initcall(). The
>> > libgf128hash initcall still runs before the libaes one, as libaes
>> > expects.
>> > 
>> > With this change the library initcalls take less than 2ms, and all
>> > initcalls are done 263ms earlier.
>> > 
>> > Signed-off-by: Saurabh Sengar <ssengar@linux.microsoft.com>
>> > ---
>> > On x86 this selects the code from the boot CPU's features, rather than
>> > from the features common to all CPUs up at boot. I don't think that
>> > matters: the alternatives are already applied from the boot CPU's
>> > features, the secondary CPUs set XCR0 from them, and a CPU brought
>> > online after these initcalls was never checked either. But please let
>> > me know if CPUs with fewer features than the boot CPU are meant to be
>> > supported.
>> > 
>> > My patch to batch the static call text pokes on x86 [1] gets all
>> > initcalls done about 108ms earlier here on its own. With this patch
>> > applied it makes no measurable difference on this guest (3435ms vs
>> > 3440ms, mean of five boots each), though it may still help elsewhere.
>> > 
>> > [1] https://lore.kernel.org/r/20261209183846.1067377-2-ssengar@linux.microsoft.com
>> 
>> I agree with the premise of making these run earlier.  However, this
>> patch overlooks that most the crypto and CRC code uses kernel-mode FPU
>> sections, which need to be considered as well.
>> 
>> In most kernels the requirement is just that the code functions
>> correctly: either irq_fpu_usable() needs to return false, or it needs to
>> return true and kernel-mode FPU needs to work as expected.
>> 
>> However, the FIPS self-tests are in these initcalls too (for certain
>> algorithms like aes, sha256, sha512).  For kernels booted with fips=1,
>> kernel-mode FPU does need to be usable in the initcall, as the optimized
>> code is supposed to be what is tested.
>> 
>> Anyway, I'll look at the details of this patch and whether there's any
>> interaction with the FPU initialization code.  Just it seems this was
>> not considered at all yet.
>> 
>> - Eric
>
>
> Thanks, I should have covered this in the changelog.
>
> I boot tested an earlier version of this patch with fips=1 on the same
> guest, and it came up without any warnings or panics. 
>
> Here's my undersatnding:
> On x86, arch_cpu_finalize_init() calls fpu__init_system() and
> fpu__init_cpu() from start_kernel(), and fpu__init_cpu() sets
> kernel_fpu_allowed on the boot CPU. So kernel-mode FPU is already set
> up before do_pre_smp_initcalls() runs.
>

We should be using alternatives patching based on [synthetic] CPU features
rather than static keys if we want the patching to occur earlier. When the
algorithm gets registered is not the problem here, it's the static call
updates, which are redundant in many cases.

E.g., cpu_feature_enabled(X86_FEATURE_FOO) will be patched before SMP init
into the right instruction, and so it can be called directly from the glue
code. No need to wrap it in a static key.

There may be more complex logic that we cannot express in the same manner
today, but we could add synthetic CPU features for those.

