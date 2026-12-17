Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501930;
	b=epIIwzgAwb5hPoGktKIwdgHqeQDIQzXaDXnHt/OwBMecVt8aBckAZOXm8B0VJg/GhiIK
	 MG48iniZHZvnjNoauJwhTN+LCePN5puLx8tkkow/AsXZDEMUr54Rh2PbmaYRQ+cFsW6L+
	 fF73ugLo0U5hOJHt3tSafuYr8xWqfXHcFiEHKxNLKRjPT2UEjMIyDY6Os94/F8XgRbp/0
	 fyhEzRIkZOfG2kU/eX9Ho1FFTaAKQgUlVaC0+IKFYa/xmaONWIjvU4wrgT+rf31SvUT91
	 Pp9g0a2Ykh22j+Ti+3+gdWAXbfZ82NnrBuF0MMiBnrxLY2TQTWhg7efdamoQwOY4sMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
	b=AaQtjXdgiYI3VOcK/vzbfcU/OpJ/4PYa4/zKYc0i4hdrqSzg9zeVYnDPPgnhdrtrKTlD
	 qL0ssV1CMfcQDKnGEChFWMQu5szOgsVRzE7PKEz6SdbKr22ow8tbjTP0wfnFSQ94bWbJQ
	 RthEQJQOHTSm1GvJxNDus3UoPhuFhXrtZhIzZunWeOX4WjOZDpEt1jZx70jVq1ZfHF1EJ
	 gTf38neJuzp+g/RNi6DJ06m3PC18+b1UcI9xeXl6+ZYv+HcMIsH+WviyhUmnYVVxWOhUp
	 HnYfv4fuKR7221nJJclvmie0rK2Np3QE51uuXG2oXMk2Nm4oC/LY0k7k2jr8+pxbmZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVpxd4i3;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 954F7606A336
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 10:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 954F7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVpxd4i3
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso312133f8f.2
        for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 02:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501928; x=1798106728; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=GVpxd4i3Zw9cf0XZeS15TCYj5ETymDSUlNXgmGbBbBaVwr9ccAqwk3jp7dn+RVtMOf
         F/c8p1o9vOXtUJ/2bLTXXqAaiI3ibCkB1bs3qY1pSlthXidfSjBrwaNuaFo/axRs8snI
         XWabtWwhN4/3YkoRhn2xw4s/IAD4ZbNdt/8f7oD+WQ4pQ0MZXvAbkQVo7HfTA0AUYI6L
         ibU2mMgOmpDOoQ3q8VDjJDNrW84AwPire/dDGx+hctehrwPfHY267KevSzl04Ay6t8vN
         VANKkryFFNxleRvTZJ2ZIyrogCBGZxmq94Pdn0bqgeBFiCf8Sn0Rck4bcoe+XTbt8Ihp
         yhHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501928; x=1798106728;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=HhHb3obMRaDo58OvlGM2yfLkZc9DEchqEVHaNl8G6d87K/2a/IEx/kjGqaXT9aahtH
         yRTYC8CK4D9xhYCh8mABihLoWvJMGM2YCcGnkzrzSYYAkZkeED2GPr1B2ZPSr6vwRJbL
         F1n/3pocBh/QESf+EMPia+s+OSUXH5PpksFboViX7MuS3vspwGqLvw+kguolYrxeHmY5
         cjD+k/JrilROpZliRZOu5iKafiEFxZrNtpoZUIRqaqU/lIgIj4yjXJIumMP/cLGCMm/I
         BbNWt45W97UCv5flrM8qsRBJCvIQqltOTkvLF3s3ClQuCalvAWSgCgqMUesiv0XAeW/H
         XzGg==
X-Forwarded-Encrypted: i=1; AL+hErHees7p9e7PaE4A2OM/ix/mCutGsmvnUjLSRhAoq7pLlhdB+beYX005WuIPRv3EYsHQ+sLnrxs6YoluVYY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxRgT6Q7kapWbz/YnaDlppLWrrvx+lOqWbMkmSGZENXj0WPzFr
	kTRTqKRlikhCk73DZCrwRk8z9ho4UrqHM/ejukbpeD7iVtudiugs5Rtu
X-Gm-Gg: AZFdTZd0d1/A1c/68Ldgu7Oys38lvfc/bJbCctanqp+DrPYk2+Na8829BgU+8du1BS9
	cVTJK+c9qeHymindtyyXcZTgzs8+YPlIssWEzYrus/WPzHPu+7ozTiVSC8n8QzAJKzwsN5kI0H+
	wT7Lf41f3I0G/WdmIBhce6IKi8Z9hywCE1ZzH8svYjpY23aiGUUdZD7WJt+U9ZoIBj8j2cKxWwn
	i0BP3+9UByoEUu3amFizanqbxPCe0Ft092iQGJ/cQ8DcqyWQw5eHawavcArmy95J8xaNFgnwZkX
	wsx6Q7y2JNsXDUGNIUStlNQKbCUX8TnWNu0X2cDwVjcC6qlzxnRyTEzSXxQXbjZgu8h58n6G5Nj
	TdnHiyjjqwA+3IuvT5rUVDrIi12hYCOggtx6ou3vAzRJH8d5ahsQhGBGfRzQ8RTqbqvWkaOFIlA
	d4iQpq/1Lph4zEi8PH58vVNgByYK0/MYg9h3PM6jzlafBcB02IiCbHXVJ/mtig+XMj7tk7qj3pt
	iKvh24Zui55BIkQqzrK3+MTJZoebiEPHdpRY0neuT6PBs70Gq78vdNmeXOKgIyl8Hst0Ly0ccQc
	i0yp9w3fyBtJSE23pWHbq6bghkUnfxYTYj2SxTpE21xKJ05EvOkW0EMpqhGhAGIxxdQ01+W5cSs
	BDdZxG4kpTAt5LAGVEeo1HZ0IsR0p9pqv9GpGT3QoIGAV2LUQv7XcZQnXTcXa+dS5KObDsXg1dO
	nTJhiZfC2x/KImag==
X-Received: by 2002:a05:6000:1445:b0:4eb:65e7:b4b6 with SMTP id ffacd0b85a97d-4ec1d987fd0mr2318245f8f.44.1797501927657;
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm11514839f8f.41.2026.12.17.02.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Date: Thu, 17 Dec 2026 13:05:23 +0300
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
Subject: Re: [PATCH v4 1/7] PCI: Report inaccessible devices during state
 restoration
Message-ID: <ayOz44xa6bs0y2mW@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-2-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-2-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:11PM +0800, Richard Cheng wrote:
> In pci_restore_state(), the origin assumption is that the device is
> accessible throughout restoration process and the caller doesn't know
> whether it fails or not.
> 
> A device can become inaccessible at anytime. Continu restoration can
> trigger additional errors in such case. Plus reset and state restoration
> can fail independently, they do not guarantee the success or fail of each
> other.
> 

What does this look like to the user?  This sounds like a bug fix but
there isn't a Fixes tag...

> Check config space accessibility before and after the restoration.
> Return -EIO if the check fails so the callers can decide how to handle
> restoration failure.
> 
> Signed-off-by: Richard Cheng <icheng@nvidia.com>

regards,
dan carpenter


