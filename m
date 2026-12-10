Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889717;
	b=ZA5WfaF9xoAZbewjhDBgamI+Y+GbrJvWOsy2/N9qeTHERmCGvJA5cDAV5s0SFLuNPP7v
	 GvrTYO+hoTQ0ZWqCg6e0PAL2ftlA6jbzgfOodbc8b8qTnmmHF0lDWh9W+irsVmjHHvAUA
	 dvNMQxEGCKSM6jBFauofIc02+4uvAo6ZxeopW6LjKcovrI3fJ0qcz4qbDWX6zy4BOcFhw
	 D5JXpXFL2GGlK9k1pq0A2Jfc4ZKeD2+NltnfcgRlskefpK+DhYl+FIFWrBZUiJlQr4C7t
	 m7Lz8/FYD1w9tf7vp8eegBOE6o0t9gdN9v1IldYXcQ9cBYYNpzV0Zcgv315I7ySB/3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889717;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ob3eBE8daXJ6JL8kT9wpxeuBDp2fZdwU+Jqb19n6bJw=;
	b=veEwYAERRqLcPd/RxTxdJorD2fIGkq2KdBgQQIznMYKQYy5U9nb6hEwF2Mq28/Z7ZICI
	 nwDK/f5sIL1o1zYOsiM48CBTveAt5lAhkFE5H8yhVsjxkVLJNa6eqvEWsKlvXuye8mv7W
	 +1tGVwIQeKOHkEqphSXXFJg7kjkoBGROV5i2D4C4rLtZsGTXPXyelKi6LWgMcxNB7DQ2B
	 VZmm4Yd3bA7G7cwzaRAYnsd0GscCernffdZvq/rBY4jHmRYxoKlqTvNdziTYKPCOKN2FY
	 901gICq/r3+47aAcf+cxfMV95rxSwpHg+N+gAHhghhMAQraNvZ5SIfWrqzlW+uBu9OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53640606A31A;
	Thu, 10 Dec 2026 08:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53640606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 3B46A24282A;
	Thu, 10 Dec 2026 09:01:56 +0100 (CET)
Date: Thu, 10 Dec 2026 09:01:55 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Ashish Kalra <Ashish.Kalra@amd.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, 
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>, Vasant Hegde <vasant.hegde@amd.com>, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	"David S . Miller" <davem@davemloft.net>, Tom Lendacky <thomas.lendacky@amd.com>, 
	Michael Roth <michael.roth@amd.com>, Borislav Petkov <bp@alien8.de>, linux-coco@lists.linux.dev, 
	iommu@lists.linux.dev, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] Fix SNP shutdown failure in amd_iommu_snp_disable()
Message-ID: <axpcXciIZwJ47k4K@8bytes.org>
References: <cover.1796672218.git.ashish.kalra@amd.com>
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
In-Reply-To: <cover.1796672218.git.ashish.kalra@amd.com>

Applied patches 1 and 2, thanks.
