Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836938;
	b=ZlR0ZaTMQeFX/vlQUxUTLV1fcT507AH26ohfxfEU4Qh/oVxEk7SKmVBNXyegyQF14psY
	 Tt7wQz6Hw9b+fHrn4dYlKRDJRJTQndkHXiyCPYxXR1nNm36Vnbo3XkoZCcnCA/WyRIsQR
	 VzLKrsMD7JNskBpotaDSmbqmjo2Wb+TV0SSeDgsxMFzTYKoaZdrXMmaBH7lGQHV397e33
	 yRxYAzLvHed34AG9WcU4JrarCSaKpXf3mDTvkS0Cz96TIRI7HHDLIJBEFOYzR4ME758/i
	 N2q10xYvMGpTjiMD+rRzMIwbxzWNWV2D+bWb/R5TbzsKoXH9jX+a+n9uV0PZM02QeMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836938;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=8oyI/vtEd8LvKKmE3WrLiyQJwHW2s9fe72g3F5iA+TU=;
	b=WGMJH9EaaHVToJMJWfz9gR6RlOZ8a+KKQ1Dk+X0MjvUgjxBOSJ/KosbZ0A6QOX8DKbL7
	 NETBGiDFG0NPVe6eSInLYUGcSjt5t7ODnWGx2aJGqO4GC2pw8Okv5T1XsoEbeFifRTjvv
	 7NYmJd4990VyleecV0Ogakts2K+3aEXtU8V8OCQCLrE9bFm3rnjxJxmXDTrU2Q1fGy3UU
	 0m615slRclsn068obw8m9V8lFz9AKERWwlOg6nUw5LfvJFhXRUm8iBGBVTD1bOfimTJ3y
	 BRGaFoYEqvo9oU7qCz7n9wsJh+gUVXISPKRPeqIALeWGaRiwgG4gYQE1CVQ8+DJBszA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=IG4SNq0l;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6FF7E606A330;
	Wed,  9 Dec 2026 17:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FF7E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=IG4SNq0l
Received: from jeffbarnes-ThinkPad-P14s-Gen-2i.corp.microsoft.com (unknown [52.177.6.131])
	by linux.microsoft.com (Postfix) with ESMTPSA id 5E80620B7166;
	Wed,  9 Dec 2026 09:22:13 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 5E80620B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796836934;
	bh=8oyI/vtEd8LvKKmE3WrLiyQJwHW2s9fe72g3F5iA+TU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=IG4SNq0lxfJKIekbXBYHtdEikpPABRzxfPx5Xxd6pP7juwFWgN2s6SeovZayRoJ9p
	 JbwTXIBF9CBbymO19cheJeRVis0o7kVUzA5Hk0H1K7ru718NATSWlGZL+BU5LqFl7y
	 bxMoyeWmh/akXAmVEB7DOi3I8iw6KTC+7nNKaNgo=
From: Jeff Barnes <jeffbarnes@linux.microsoft.com>
To: linux-crypto@vger.kernel.org
Cc: herbert@gondor.apana.org.au,
	davem@davemloft.net,
	horia.geanta@nxp.com,
	pankaj.gupta@nxp.com,
	sahil.malhotra@oss.nxp.com,
	changwei.zou@canonical.com,
	meenakshi.aggarwal@nxp.com,
	tudor-dan.ambarus@nxp.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] crypto: caam - fix in-place RSA DMA mapping
Date: Wed,  9 Dec 2026 12:22:01 -0500
Message-ID: <20261209172201.78203-1-jeffbarnes@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261119195948.816661-1-jeffbarnes@linux.microsoft.com>
References: <20261119195948.816661-1-jeffbarnes@linux.microsoft.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Herbert and CAAM maintainers,

Gentle ping on this two-patch series submitted on November 19.

It fixes scatterlist extent validation and in-place RSA DMA mapping,
addressing ARM-LPAE/IOMMU unmap warnings and RSA self-test failures on
CAAM behind an SMMU. It builds on Changwei's v6 error-path and
destination bounce-buffer fixes.

Could you please let me know whether any changes or additional testing
are needed before this can move forward?

Thanks,
Jeff
