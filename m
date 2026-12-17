Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502663;
	b=QPh5IqWkZM8JRaWuS8XMlQztU/+CQfRxPW/+3ORqBxrm/nldZqd8Mg5ZMKOIwwnqv6lq
	 4Lgx+Bo90FSncgwo+YeWmnorC3xSTfye+f//iNMk9WSrhEfpYvL2GtrWB2NzZ7wfebWtL
	 5Uowrn1o3OMaxK1eiwTvo7vLCccxYUInwC9F7QvTEtFU0YRnpiXrE7vsNmvabhuY2nTnb
	 O4HlZ1tsuXy3qe02fM+QDx7FbkHJgfOw3cqc29ARNhdA64H6k+DEEoq5dC/1oxB/TeyP3
	 vSqHnzddG6ejZyb6MoxmhJ0yi2ZfaZZbw2oVJsOnpv6F+pTlU9uSpSZFBNe84LjZmEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
	b=SgpKJr0AywprG4sMF0dYPyBUiPUunEYSCGOxQ0BRoK4vyuxr4TFPzu8DhaHgd41ma4Vv
	 mize0031AG2hrR7gkhd3ibpPP2u6Rw+ZlHQX3FbEfFiRzYeVDK2DauBDP03kiRyVvusb7
	 PPPrqNyRnP47VqBQBjdCQ6OqAQjQ14rIickVSwg5gAtGuNwX4BGCcDbq0t10RCzJ5zIvQ
	 3h1Xbd2DRZLNPVfb1uTy+19L1w1EXafzokoR62sZNcyExsB1xOuR2ZMkI1XiLLvaiJTCW
	 yYZyPgUvNXGMz8BNWymti3utM1JLOxYb9f3utMekVg9K0ZUZaF/yxqmyHG0o2oH35UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akrsb+gr;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF15606A336
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 10:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EF15606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akrsb+gr
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ebe34a780dso318154f8f.0
        for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 02:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502661; x=1798107461; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
        b=akrsb+gr06cji4HlwaufoKzCDlixBFfku6Fxlwn/cEc3IUIR8IgO+zZZo+JsozhLEQ
         aSi+QWgXCIjhhVMebLdhmXqDf0ObmfhmCAU85uJ7sTY8bXNPH7/z6QvwuijDTyrN9dpS
         WU72YjLx2DgV4yL9ugF5rq9x0zePbm7/LAH+yISMcXR5lJPHIMWZqPaMRvr8e0pdWv9D
         0ryHYvlbZ8F5Lv9wA+IsuO+xYgJRJkf0kW4vyZKrg76G8uLaLibf6paccDu6hM0JvQVU
         rUJF3S58FaAx4Sc6nu5W/bP2sFID8AD7/2iGPkyccrcfgCX+4dleIlGQixz+9+B1b/3z
         bJng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502661; x=1798107461;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
        b=N9InuypGe/HY1yo2pJkyEGVMFRM+1RJODIAkFxDr3zI7/XBiAwx2D/CP1DqUY0cbuE
         ZNZEwXsyJc/DzlWEoNppwYBtGTc7sQrFCoPKS96kCe5k67ey6lQUE1sGsM98CaLqmj4R
         IXX34xknO1IG1QV3A9d4nCKmX8hS/fCrwviWRC8oL0VbsbuslsOyVm0SNxIR7Vyc9QVE
         Xj+GZ9wnrN1dgdOeEMxpy93qHbY/ahnBhrkT4EcOkEhhVd2xp+ISDvgxA0fIjaSfZzS/
         yppQRzkkFrKHymkM/G5DZS5K5xz8Yu4aMSQLBi91qweC9OSf1ege9J5mL3M6n6fwfRq0
         lu5w==
X-Forwarded-Encrypted: i=1; AL+hErGZ6MHf89XH0clSZ8sohdXdVfhetFBlEBZdiIZ1ma3hJSM/1LM1To8OCO4c7r9sXRvQTbKdEalWS55jqhc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOR8473ckMML/y21lhUiNR8o1qP1VeffFM2QFDwD2c/ZklwBMR
	bwbz4hLNR4+pXRSIkVKDD7nvaGn53Tx93mBnBI9IqD8T7Kkwmn4AJiuI
X-Gm-Gg: AZFdTZfzgj/z42Xi3DjVZldoqgX59IpUgYdYl/+B6jX1SOI8tVYdVvIFkrP45En7u8U
	4xPyJOXvcvwmO+0UOvkxoJV7uqiXxbtDJTFC8ogS4xkRmp5Ce29+znqhutt+x9OJNKBpjoWA9JT
	p6XLdGGjufZ/1+mX4Q2gsRGaFoHE52lkVPGpmkyedVAh1zUWXDDrZVYhQrPr/LhgwQVNOuaXdQl
	K2e2laSgDIcpdOlwijBY5QTXByeJ7TZWgCyst/zedLtCmQ9frGxea1OSk3Z2pO+3qLPyp4tClX+
	oU8r0KeCDG3aAQ+WGKCY5pNziQTQmKqMpwh/mv8Lp6rvBDuw7QxyTBzt/iNAse7zf5UvSa2gzPr
	pT+PWCxkJ233Cn3n+Uw3VKczHMZdEEKSOwoiGv17+qjUQ3uilpMyIUcyhaf0BslnrvObrbeyEy2
	HAllDv8Ht4Ko9+RooSBJ1pyblTdboi0zCrY1jDl/Z4H6XYRskmDh8gtx1if6jAGYX8sVAyvqmlc
	BuL8XOZaGYpJSUuX5XgM4iPbVbhlubdR4YKgPt+RrPF7IhhwmCaV0aMzCgyI9XNNc9PHn5zgsL/
	CMBSgCeU3alJceikeyOdJGpU2ROSWGxFYr2GMxLdTMfVlniOvStEDVbAt7oPYO81Pw//gOPQKDr
	ctJ7vFPkSjxxrqOGSDr7gzP3049pjIzrrJ2EEKyIN7X1Dw1sRUA3oit77rFf4kEfd9nvtiSSeIf
	DlP5UNP1PpzLbjWA==
X-Received: by 2002:a05:6000:310a:b0:4e1:934c:e029 with SMTP id ffacd0b85a97d-4ec1de5bea1mr2425916f8f.30.1797502660830;
        Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7f7sm11681823f8f.9.2026.12.17.02.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Date: Thu, 17 Dec 2026 13:17:36 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 0/7] PCI: Guard device accesses during reset recovery
Message-ID: <ayO2wGVKedL8oW7a@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:10PM +0800, Richard Cheng wrote:
> PCI state restoration may proceed even when a device is inaccessible.
> Accessing the device in that state can cause additional errors,
> including Downstream Port Containment (DPC), as observed during
> MSI-X table restoration.
> 
> A PCI device may become inaccessible at any time for various reasons,
> including surprise removal, power failure or DPC. Therefore, checking
> device accessibility is inherently racy and can only be done on a
> best-effort basis.
> 
> Reset and state restoration can fail independently. This series handles
> the case for restoration failure, while leaving the reset part unchanged.
> 
> This patch series guards the restoration of PCI device state with
> accessibility check and propagate the result so callers can decide
> how to handle the situtiation by themselves.
> 
> The series is categorized in the following way:
> 
> Patch 1~2: Report inaccessible device and propagate the result
>            to the caller of restoration operation.
> Patch 3: Pass restoration result to reset_done() and modify
>          the drivers without changing their behavior.
> Patch 4~7: Modify the driver that will affect their original behavior
>            due to inaccessible device.
> 

Part way through reviewing these commits, I realized that maybe the
cover letter explains the motivation and it does...  I guess it's fine.
What's the story with the MSI-X table restoration?  That one mention
that something occured is the only description we have of the bug...

regards,
dan carpenter

