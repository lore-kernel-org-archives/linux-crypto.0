Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318392;
	b=tA1fJIVyK/SYCr87fIQbbvA0+eTX5wkoMrFlgpEhOTtpHltvDEotxrqWbck+VPmQpjCG
	 4c5kfOqFSvyDj3fguPh8yNJ+nFcrX93EQaYQb8qXzDhaEKuZppQyxNtXNMWzmHDTsBWhi
	 zS/yO2b5ERu++7elfW5Ah5PCq7BsifjS0XMPlavvaqsALK/rx+2VBHeDL0VuBSqCJIrqQ
	 3chCNvGX5fQ4F8lrsAgLkIY5HEgDzlivD/GTcEDsALEZjNc8/FxiemBwAdFLr0zd45kpl
	 hdyRACwZqv6g4ITONdLBdxx8KGgzLXZsUU++zHlJ8liubyk8OcTB6GIn38kJLapY1Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318392;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wcHRnzz7waSa4DB6fFcfFn6K1bMz6zmlQPp4gddyD6Y=;
	b=K8m5Pq52n8mxSn2EoA1PCirVp+7qRM5FSA8bb6pim3UHeePrf7ydvkGM85od9SlM27+6
	 Fmec3DDkz462EmWh79tt5GduIYGcQ1qdyU0VMqWuyaX7TorEVo0fTOQ39o+ONQMreoLXv
	 AneDi4/6r6m0VN4NRQ8a3yB1jUn6u0tf9d+pYdOXCydXnHigOjXtunQS/OQ9Qe3niahPP
	 OF+9ZXPz1iGqMaQ4sQP//umwAtNlGjeSAS24EXOR6dtICra9crZk2swQM6wsNXWBFbatu
	 7304WiXZc/6X3Gtg6+WAMdGlqyczjRkMk2W32fJcef56lVGNvIamjAez+6b6YSviIhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVqmWBdF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD1B606A31D;
	Tue, 15 Dec 2026 07:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVqmWBdF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 410061F01566;
	Tue, 15 Dec 2026 07:06:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797318392;
	bh=wcHRnzz7waSa4DB6fFcfFn6K1bMz6zmlQPp4gddyD6Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kVqmWBdFOGjree28xqPKemYtxfemCfufMwVfm84MIAqx9+JsebCSiaKmgQhV29O7p
	 qgzJHMi+pdLXtfr/US9rdxdU5ods/JFVOO/AiDoIS5oe/4qy8aNyL4UPOHzDJmKf2Y
	 Gq612ihUeS7Zs3Di91qIIBXuLqs9fh2W/NiPBPovKfONlrWssdugl3x0tRxPE5RMvI
	 Qh4fwR6/fq+pAYjlqEE7RbHIBdNscxTECRyfu9OfT/TpjC2DVcduBnkytB9ZxzJzNj
	 SSUBq+gN21jVOJzIo6JDLriTtHG0GUgk5Wh5ZlDrH4iKTitVwdSqgAtbJXRe8oaFj7
	 jBYqhKoiPZm4Q==
Date: Mon, 14 Dec 2026 23:06:30 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-crypto@vger.kernel.org, x86@kernel.org,
	Lukas Beckmann <lbckmnn@mailbox.org>
Subject: Re: [PATCH] lib/crc: tests: Test longer lengths up to 1 MiB
Message-ID: <20261215070630.GH2830@sol>
References: <20261215065020.567530-1-ebiggers@kernel.org>
 <sashiko-outbox-270095@kernel.org>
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
In-Reply-To: <sashiko-outbox-270095@kernel.org>

On Tue, Dec 15, 2026 at 06:56:47AM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Is the description of x86's 32 KiB FPU chunking in this comment and the
> commit message accurate?
> 
> Both CRC_PCLMUL in lib/crc/x86/crc-pclmul-template.h and crc32c_arch()
> in lib/crc/x86/crc32.h process the full length inside a single
> kernel_fpu_begin_mask(0) to kernel_fpu_end() section, with no 32 KiB
> yielding loop or 128/512-byte tail-splitting rule at this commit.  If
> x86 FPU yielding is planned for a follow-up change, it should not be
> described here as already present.

It's done by the patch I sent right before this one.

- Eric
