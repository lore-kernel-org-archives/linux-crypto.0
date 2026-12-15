Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303366;
	b=rIyHkvdhsqFEszdLzFcTW5g/zp+7pB8NasARBG/YWDC2Tuxr0Xdn/YNyXn5ZI1w1Jav5
	 T2GwxqeXt5/qAq02o6oYn8eORsdu4r/ypolA3/xeyBObyUEYF5Uzcd66VrtDOZeF9NIUA
	 maa8JYd+AaBBgCaBqe7F46DnFEPR9ievOvc6zYXVISLJJNIICQcpIKpz2d+k59WvZqCec
	 eXqBAGWpxU3ldbYmv19n9gjugPMDBKYs1KEXmv6HYxBju/xxO4fIuXdmoFMR+Wgm9UEK7
	 qLvbQStlq9GFSgqIiE4Ouh+rvvtqg14Y1eIQ1d+vAyr6k+lRkiSRjtpaHevEHBxMfzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303366;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sEil9bGx3iNfEK4y+vjg895StXNWdiTv25OJEt38Ve8=;
	b=mO+6axgHQPDzqiG8GvhHk5LRCH95Yh7ncHK+OKaExPgDymESTAegNFNvNGaJaF7O+r8m
	 ruOwT6H/FlMKQ1lk4t+GGbYyDcQA2dvGz8U1t9sUC1l9eoEYyNMWlgi/TLTCfX+MU5bPm
	 C35MUEtw/ZoAIOMY2muis+NF17poHXAVOpAvn5mv8sgm/K/Yabnp2fc8Zko5z046H2+Me
	 PbYpYNtNMkmamcMVcyQIqFCbzeOPcBdcKMQuybwVSl8l7Qgz85vKzxQtJ1Ek2EVsLe85m
	 BBD4DO4JNMGZEHy4pYaW2oCkIIZgA9klep+AR8tgv5Nh3RNR8OiEgdC6/9HFE5tof5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nY6aT/Md";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1211606A33B
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 02:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nY6aT/Md
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 596FC1F01565;
	Tue, 15 Dec 2026 02:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303365;
	bh=sEil9bGx3iNfEK4y+vjg895StXNWdiTv25OJEt38Ve8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nY6aT/MdDyyjk+WUByYK8q81mpQ0ztya1E/eBqpEEArvpRiNTeTHVTXK4ZhZr8gE/
	 OvFXekVCst1LLhhVvBrKbHTTOIhBto4lUk91EmGMyRnFzCZEToVevxp4xFnqwK6OkM
	 WuiGNZ/v7TlLdCvD0XD4r+t3FBeOOxpvQgwA6VppLJD/Kb8YRKwVToMluj+LlGrSg8
	 AJB21D1s2IVY7F8wgnzCkbkX3bLuvL1fYTfe7PJC5vKAPrT/88CMdfsN4d4UfVhabt
	 M4xLUWFOBF1YpdnY/79uC5TjMVGwYBtThiAS7o4PByRszAMxX6l/l5fMj2hnZvj9Ih
	 AHS4B2PRs8w6w==
Date: Mon, 14 Dec 2026 18:56:03 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Shreesh Adiga <16567adigashreesh@gmail.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-arm-kernel@lists.infradead.org,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH v3] lib/crc: Improve Barrett reduction for arm and arm64
 CRC-T10DIF
Message-ID: <20261215025603.GA2830@sol>
References: <20261214165019.501112-1-16567adigashreesh@gmail.com>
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
In-Reply-To: <20261214165019.501112-1-16567adigashreesh@gmail.com>

On Mon, Dec 14, 2026 at 10:20:18PM +0530, Shreesh Adiga wrote:
> Use 64-bit polynomial structure to implement the Barrett reduction
> sequence with 3 PMULL rather than 4. This is based on x86's
> implementation and is described in the Intel Whitepaper for 64-bit CRC
> reduction.
> 
> The fold constants are kept as 16-bit values, as they are shared with
> the non-PMULL (p8) code path. So unlike x86 crc-pclmul-template.S logic,
> x^48 * (x^80 mod G(x)) can't be taken from the 16-byte fold constants,
> and is kept as a separate final fold constant instead.
> 
> Also change the Byteshift table to be similar to the crc64_nvme one
> and replace EOR with 0x80 by bitwise-not MVN which saves one
> instruction.
> 
> Tested for correctness using KUnit for AArch32 and AArch64 using QEMU
> for both p64 and p8 code paths.
> 
> Signed-off-by: Shreesh Adiga <16567adigashreesh@gmail.com>

Applied to crc-next.

- Eric
